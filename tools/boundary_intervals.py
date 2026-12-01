"""Certified continuous Euclidean boundary coverage, independent of layout tools.

Input polygon coordinates are bounded integer nanometres. Coefficients, topology,
inside intervals, and comparisons use exact fractions. Irrational square roots
are enclosed by integer-isqrt rational bounds at 80 decimal places. Decimal80 is
used only to render human-readable coordinates; rational certificate fields are
authoritative. A +/- 1e-6 nm replay deliberately leaves threshold cases unknown.
This module does not certify paths constrained to a well or electrical topology.
"""
from decimal import Decimal, localcontext, ROUND_HALF_EVEN
from fractions import Fraction
from functools import lru_cache
from math import isqrt

MAX_COORD_NM = 10**9
ROOT_DECIMAL_PLACES = 80
ROOT_SCALE = 10**ROOT_DECIMAL_PLACES
EPSILON_NM = Fraction(1, 10**6)
ZERO = Fraction(0)
ONE = Fraction(1)


def _fraction(value):
    if type(value) is bool or isinstance(value, float):
        raise ValueError("exact finite number required; bool/float are forbidden")
    if isinstance(value, Decimal) and not value.is_finite():
        raise ValueError("finite number required")
    try:
        result = Fraction(value)
    except (ValueError, TypeError, OverflowError, ZeroDivisionError) as exc:
        raise ValueError("exact finite number required") from exc
    return result


def _point(point, integer=False):
    if not isinstance(point, (list, tuple)) or len(point) != 2:
        raise ValueError("two coordinates required")
    if integer and any(type(value) is not int for value in point):
        raise ValueError("integer-nm coordinates required")
    result = tuple(_fraction(value) for value in point)
    if any(abs(value) > MAX_COORD_NM for value in result):
        raise ValueError("coordinate exceeds bounded domain")
    return result


def sub(a, b):
    return (a[0]-b[0], a[1]-b[1])


def dot(a, b):
    return a[0]*b[0] + a[1]*b[1]


def cross(a, b):
    return a[0]*b[1] - a[1]*b[0]


def _orientation(a, b, c):
    return cross(sub(b, a), sub(c, a))


def _on_segment(a, b, q):
    return (_orientation(a, b, q) == 0
            and min(a[0], b[0]) <= q[0] <= max(a[0], b[0])
            and min(a[1], b[1]) <= q[1] <= max(a[1], b[1]))


def _intersection_kind(a, b, c, d):
    o1 = _orientation(a, b, c)
    o2 = _orientation(a, b, d)
    o3 = _orientation(c, d, a)
    o4 = _orientation(c, d, b)
    if o1 == o2 == o3 == o4 == 0:
        if a == b:
            return "touch" if _on_segment(c, d, a) else "none"
        if c == d:
            return "touch" if _on_segment(a, b, c) else "none"
        axis = 0 if a[0] != b[0] else 1
        lo = max(min(a[axis], b[axis]), min(c[axis], d[axis]))
        hi = min(max(a[axis], b[axis]), max(c[axis], d[axis]))
        return "overlap" if lo < hi else ("touch" if lo == hi else "none")
    if ((o1 < 0 < o2 or o2 < 0 < o1)
            and (o3 < 0 < o4 or o4 < 0 < o3)):
        return "proper"
    if ((o1 == 0 and _on_segment(a, b, c))
            or (o2 == 0 and _on_segment(a, b, d))
            or (o3 == 0 and _on_segment(c, d, a))
            or (o4 == 0 and _on_segment(c, d, b))):
        return "touch"
    return "none"


def segment_intersection_kind(a, b, c, d):
    """Return none/touch/proper/overlap, using exact rational predicates."""
    return _intersection_kind(*(_point(point) for point in (a, b, c, d)))


def segments_intersect(a, b, c, d):
    return segment_intersection_kind(a, b, c, d) != "none"


def _edges(ring):
    return zip(ring, ring[1:] + ring[:1])


def _ring_location(point, ring):
    """-1 outside, 0 on boundary, 1 strictly inside a simple ring."""
    hit = False
    for a, b in _edges(ring):
        if _on_segment(a, b, point):
            return 0
        if (a[1] > point[1]) != (b[1] > point[1]):
            x = a[0] + (point[1]-a[1]) * Fraction(b[0]-a[0], b[1]-a[1])
            if point[0] < x:
                hit = not hit
    return 1 if hit else -1


def _location(point, rings):
    loc = _ring_location(point, rings[0])
    if loc <= 0:
        return loc
    for hole in rings[1:]:
        loc = _ring_location(point, hole)
        if loc == 0:
            return 0
        if loc == 1:
            return -1
    return 1


def _freeze_ring(ring):
    if not isinstance(ring, (list, tuple)) or len(ring) < 3:
        raise ValueError("polygon ring needs at least three vertices")
    points = []
    for point in ring:
        if (not isinstance(point, (list, tuple)) or len(point) != 2
                or any(type(value) is not int or abs(value) > MAX_COORD_NM for value in point)):
            raise ValueError("bounded integer-nm polygon coordinates required")
        points.append(tuple(point))
    points = tuple(points)
    if len(set(points)) != len(points):
        raise ValueError("repeated or duplicate ring vertex")
    return points


def _freeze_polygon(poly):
    if not isinstance(poly, dict) or set(poly) - {"hull_nm", "holes_nm"} or "hull_nm" not in poly:
        raise ValueError("polygon requires hull_nm and optional holes_nm only")
    holes = poly.get("holes_nm", [])
    if not isinstance(holes, (list, tuple)):
        raise ValueError("holes_nm must be a sequence")
    frozen = (_freeze_ring(poly["hull_nm"]), *(_freeze_ring(hole) for hole in holes))
    _validate_frozen(frozen)
    return frozen


@lru_cache(maxsize=8192)
def _validate_frozen(rings):
    for ring in rings:
        twice_area = sum(cross(a, b) for a, b in _edges(ring))
        if twice_area == 0:
            raise ValueError("degenerate zero-area ring")
        edges = list(_edges(ring))
        for i, (a, b) in enumerate(edges):
            for j in range(i+1, len(edges)):
                c, d = edges[j]
                kind = _intersection_kind(a, b, c, d)
                adjacent = j == i+1 or (i == 0 and j == len(edges)-1)
                if adjacent:
                    if kind != "touch":
                        raise ValueError("adjacent ring edges overlap or backtrack")
                elif kind != "none":
                    raise ValueError("self-crossing or self-touching ring")
    hull = rings[0]
    for index, hole in enumerate(rings[1:], 1):
        if _ring_location(hole[0], hull) != 1:
            raise ValueError("hole is not strictly inside hull")
        for a, b in _edges(hole):
            if any(_intersection_kind(a, b, c, d) != "none" for c, d in _edges(hull)):
                raise ValueError("hole touches or crosses hull")
        for earlier in rings[1:index]:
            if any(_intersection_kind(a, b, c, d) != "none"
                   for a, b in _edges(hole) for c, d in _edges(earlier)):
                raise ValueError("hole boundaries touch or intersect")
            if _ring_location(hole[0], earlier) >= 0 or _ring_location(earlier[0], hole) >= 0:
                raise ValueError("holes overlap or nest")
    return True


def validate_polygon(poly):
    """Validate topology and return a normalized, detached polygon dictionary."""
    rs = _freeze_polygon(poly)
    return {"hull_nm": [list(point) for point in rs[0]],
            "holes_nm": [[list(point) for point in hole] for hole in rs[1:]]}


def point_location(point, poly):
    """Return -1 outside, 0 boundary, 1 inside; rational query points allowed."""
    return _location(_point(point), _freeze_polygon(poly))


def rings(poly):
    checked = validate_polygon(poly)
    return [checked["hull_nm"], *checked["holes_nm"]]


def _intersect(*intervals):
    if any(interval is None for interval in intervals):
        return None
    lo = max(interval[0] for interval in intervals)
    hi = min(interval[1] for interval in intervals)
    return (lo, hi) if lo <= hi else None


def _linear(v, k, lo, hi):
    if k == 0:
        return (ZERO, ONE) if lo <= v <= hi else None
    left, right = (lo-v)/k, (hi-v)/k
    return _intersect((min(left, right), max(left, right)), (ZERO, ONE))


def merge(intervals):
    result = []
    for lo, hi in sorted(interval for interval in intervals if interval is not None and interval[0] <= interval[1]):
        if result and lo <= result[-1][1]:
            result[-1] = (result[-1][0], max(hi, result[-1][1]))
        else:
            result.append((lo, hi))
    return result


def gaps(intervals):
    result, end = [], ZERO
    for lo, hi in intervals:
        if lo > end:
            result.append((end, lo))
        end = max(end, hi)
    if end < ONE:
        result.append((end, ONE))
    return result


@lru_cache(maxsize=32768)
def _sqrt_bounds(value):
    """Exact rational enclosure, verified with integer arithmetic."""
    value = Fraction(value)
    if value < 0:
        raise ValueError("negative radicand")
    root = isqrt((value.numerator * ROOT_SCALE * ROOT_SCALE) // value.denominator)
    lo = Fraction(root, ROOT_SCALE)
    hi = lo if lo*lo == value else Fraction(root+1, ROOT_SCALE)
    assert lo*lo <= value <= hi*hi
    return lo, hi


def _disk_interval(a, v, center, radius, inner):
    w = sub(a, center)
    aa = dot(v, v)
    bb = 2*dot(v, w)
    cc = dot(w, w)-radius*radius
    if aa == 0:
        return (ZERO, ONE) if cc <= 0 else None
    discriminant = bb*bb-4*aa*cc
    if discriminant < 0:
        return None
    low, high = _sqrt_bounds(discriminant)
    root = low if inner else high
    return _intersect(((-bb-root)/(2*aa), (-bb+root)/(2*aa)), (ZERO, ONE))


def _inside_intervals(a, v, rs):
    cuts = {ZERO, ONE}
    vv = dot(v, v)
    for ring in rs:
        for c, d in _edges(ring):
            u = sub(d, c)
            determinant = cross(v, u)
            if determinant:
                t = cross(sub(c, a), u)/determinant
                h = cross(sub(c, a), v)/determinant
                if ZERO <= t <= ONE and ZERO <= h <= ONE:
                    cuts.add(t)
            elif vv and cross(sub(c, a), v) == 0:
                for point in (c, d):
                    t = dot(sub(point, a), v)/vv
                    if ZERO <= t <= ONE:
                        cuts.add(t)
    result = []
    ordered = sorted(cuts)
    for lo, hi in zip(ordered, ordered[1:]):
        t = (lo+hi)/2
        if _location((a[0]+v[0]*t, a[1]+v[1]*t), rs) >= 0:
            result.append((lo, hi))
    return result


def _cover_polygon(a, b, rs, radius, inner):
    v = sub(b, a)
    intervals = _inside_intervals(a, v, rs)
    for ring in rs:
        for c, d in _edges(ring):
            u = sub(d, c)
            w = sub(a, c)
            uu = dot(u, u)
            intervals.extend((_disk_interval(a, v, c, radius, inner),
                              _disk_interval(a, v, d, radius, inner)))
            low, high = _sqrt_bounds(uu)
            width = radius*(low if inner else high)
            intervals.append(_intersect(
                _linear(dot(w, u), dot(v, u), ZERO, uu),
                _linear(cross(w, u), cross(v, u), -width, width)))
    return merge(intervals)


@lru_cache(maxsize=8192)
def _convex_polygon(poly):
    if len(poly) != 1:
        return False
    ring = poly[0]
    signs = set()
    for index in range(len(ring)):
        value = _orientation(ring[index-1], ring[index], ring[(index+1) % len(ring)])
        if value:
            signs.add(1 if value > 0 else -1)
    return len(signs) == 1


def _covered(a, b, polygons, radius, inner):
    result = []
    for poly in polygons:
        # A convex polygon plus a disk is convex. Exact endpoint membership
        # therefore certifies the whole segment, with no sampling assumption.
        if (_convex_polygon(poly)
                and _point_distance_squared(a, poly) <= radius*radius
                and _point_distance_squared(b, poly) <= radius*radius):
            return [(ZERO, ONE)]
        result = merge([*result, *_cover_polygon(a, b, poly, radius, inner)])
        if result == [(ZERO, ONE)]:
            break
    return result


def _point_distance_squared(point, polygon):
    if _location(point, polygon) >= 0:
        return ZERO
    best = None
    for ring in polygon:
        for a, b in _edges(ring):
            u = sub(b, a)
            t = max(ZERO, min(ONE, dot(sub(point, a), u)/dot(u, u)))
            q = (a[0]+u[0]*t, a[1]+u[1]*t)
            distance = dot(sub(point, q), sub(point, q))
            best = distance if best is None else min(best, distance)
    return best


def point_distance_squared(point, poly):
    """Exact squared Euclidean distance to the closed filled polygon."""
    return _point_distance_squared(_point(point), _freeze_polygon(poly))


def _rat(value):
    value = Fraction(value)
    return [value.numerator, value.denominator]


def _text(value):
    value = Fraction(value)
    with localcontext() as ctx:
        ctx.prec = 80
        ctx.rounding = ROUND_HALF_EVEN
        return str(Decimal(value.numerator)/Decimal(value.denominator))


def _texts(intervals):
    return [[_text(lo), _text(hi)] for lo, hi in intervals]


def _rats(intervals):
    return [[_rat(lo), _rat(hi)] for lo, hi in intervals]


def _strict_witness(a, b, interval, polygons, expanded_radius):
    t = (interval[0]+interval[1])/2
    point = tuple(a[i]+(b[i]-a[i])*t for i in range(2))
    distances = [_point_distance_squared(point, poly) for poly in polygons]
    distance = min(distances) if distances else None
    if distance is not None and distance <= expanded_radius*expanded_radius:
        raise ArithmeticError("uncovered interval failed independent exact witness check")
    return {"t_fraction": _rat(t), "point_nm_fraction": [_rat(x) for x in point],
            "point_nm": [_text(x) for x in point],
            "minimum_distance_squared_nm2_fraction": None if distance is None else _rat(distance),
            "no_eligible_taps": not polygons, "strictly_beyond_expanded_radius": True}


def evaluate(a, b, taps, radius_nm=15000):
    """Certify coverage of a complete segment; no sampled points decide a pass.

    Pass requires certified coverage even at R-epsilon. Fail requires an exact
    rational witness outside every eligible polygon at R+epsilon. Remaining
    threshold cases are indeterminate. Empty tap sets fail non-vacuously.
    """
    a = _point(a, integer=True)
    b = _point(b, integer=True)
    if not isinstance(taps, (list, tuple)):
        raise ValueError("tap polygons must be a sequence")
    polygons = tuple(_freeze_polygon(poly) for poly in taps)
    radius = _fraction(radius_nm)
    if not EPSILON_NM < radius <= MAX_COORD_NM:
        raise ValueError("positive bounded guarded radius required")
    guarded = _covered(a, b, polygons, radius-EPSILON_NM, True)
    guardmiss = gaps(guarded)
    if not guardmiss:
        # Exact monotonic implication: complete smaller-radius inner coverage
        # certifies complete nominal coverage and complete larger-radius cover.
        nominal_inner = nominal_outer = expanded = [(ZERO, ONE)]
    else:
        nominal_inner = _covered(a, b, polygons, radius, True)
        nominal_outer = _covered(a, b, polygons, radius, False)
        expanded = _covered(a, b, polygons, radius+EPSILON_NM, False)
    expandedmiss = gaps(expanded)
    witnesses = [_strict_witness(a, b, interval, polygons, radius+EPSILON_NM) for interval in expandedmiss]
    status = "fail" if witnesses else ("pass_margin" if not guardmiss else "indeterminate_threshold")
    return {
        "schema_version": 2, "status": status,
        "method": "exact_rational_capsules_with_certified_radical_enclosures",
        "root_decimal_places": ROOT_DECIMAL_PLACES,
        "radius_nm": _text(radius), "epsilon_nm": _text(EPSILON_NM),
        "covered_t_intervals": _texts(nominal_inner),
        "uncovered_t_intervals": _texts(gaps(nominal_outer)),
        "definite_uncovered_t_intervals": _texts(expandedmiss),
        "guard_radius_nm": _text(radius-EPSILON_NM),
        "expanded_radius_nm": _text(radius+EPSILON_NM),
        "guard_uncovered_t_intervals": _texts(guardmiss),
        "certified_t_intervals_fraction": {
            "nominal_inner": _rats(nominal_inner), "nominal_outer": _rats(nominal_outer),
            "tightened_inner": _rats(guarded), "expanded_outer": _rats(expanded)},
        "failure_witnesses": witnesses,
        "interval_note": "Rational fields are authoritative. Gap interiors are uncovered; endpoints may be covered.",
    }


def edge_witness(a, b, interval):
    """Render the exact midpoint of an interval; prefer failure_witnesses for proof."""
    a, b = _point(a), _point(b)
    lo, hi = (_fraction(value) for value in interval)
    if not ZERO <= lo < hi <= ONE:
        raise ValueError("nonempty unit-parameter interval required")
    t = (lo+hi)/2
    return [_text(a[i]+(b[i]-a[i])*t) for i in range(2)]


def self_checks():
    box = lambda x1, y1, x2, y2: {"hull_nm": [[x1,y1],[x1,y2],[x2,y2],[x2,y1]], "holes_nm": []}
    cases = [
        ("parallel inside", [-5,5], [15,5], [box(0,0,10,10)], 6, "pass_margin"),
        ("parallel exact", [-5,15], [15,15], [box(0,0,10,10)], 5, "fail"),
        ("exact flat boundary", [0,15], [10,15], [box(0,0,10,10)], 5, "indeterminate_threshold"),
        ("interior gap despite endpoints", [-20,0], [20,0], [box(-21,-1,-19,1),box(19,-1,21,1)], 5, "fail"),
        ("inside polygon", [2,2], [8,8], [box(0,0,10,10)], 1, "pass_margin"),
        ("empty tap set", [0,0], [10,0], [], 15, "fail"),
        ("diagonal disk", [-3,-4], [-3,-4], [box(0,0,1,1)], 5, "indeterminate_threshold"),
        ("overlap closed intervals", [0,0], [20,0], [box(-1,-1,1,1),box(19,-1,21,1)], 10, "pass_margin"),
    ]
    results = []
    for name, a, b, taps, radius, expected in cases:
        result = evaluate(a, b, taps, radius)
        if result["status"] != expected:
            raise AssertionError((name, result["status"], expected))
        results.append({"name": name, "status": result["status"], "expected": expected})
    return results
