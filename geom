struct Point {
    int x, y;

    Point() : x(0), y(0) {}
    Point(int x_, int y_) : x(x_), y(y_) {}
    
    Point operator+(Point const& other) const {
        return {x + other.x, y + other.y};
    }

    Point operator-(Point const& other) const {
        return {x - other.x, y - other.y};
    }
    
    Point operator*(int k) const {
        return {x * k, y * k};
    }
    
    int operator* (Point const& other) const {
        return x * other.x + y * other.y;
    }
    
    int operator% (Point const& other) const {
        return x * other.y - y * other.x;
    }

    int lenSqr() const {
        return x * x + y * y;
    }

    ld len() const {
        return sqrt(lenSqr());
    }

    Point ort()const {
        return {-y, x};
    }
};

istream&  operator>>(istream& in, Point &x) {
    in >> x.x >> x.y;
    return in;
}

ostream&  operator<<(ostream& out, Point const& x) {
    out << x.x << ' ' << x.y;
    return out;
}

const double PI = acos(-1.0);

bool comp(Point a, Point b) {
    ll p, p1;
    if (a.y > 0) {
        p = 1;
    } else if (a.y < 0) {
        p = 2;
    } else {
        if (a.x >= 0) {
            p = 1;
        } else {
            p = 2;
        }
    }


    if (b.y > 0) {
        p1 = 1;
    } else if (b.y < 0) {
        p1 = 2;
    } else {
        if (b.x > 0) {
            p1 = 1;
        } else {
            p1 = 2;
        }
    }


    if (p != p1) {
        return p == 1;
    }


    ll q = a % b;
    if (q != 0) {
        return q > 0;
    }


    return a.len() < b.len();
}
