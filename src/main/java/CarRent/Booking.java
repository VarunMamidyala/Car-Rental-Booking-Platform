package CarRent;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Booking {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO) 
    private int bid;

    private int cid;         
    private String username;
    private String fromdate;
    private String todate;

    // Getters & setters
    public int getBid() {
        return bid;
    }
    public void setBid(int bid) {
        this.bid = bid;
    }
    public int getCid() {
        return cid;
    }
    public void setCid(int cid) {
        this.cid = cid;
    }
    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }
    public String getFromdate() {
        return fromdate;
    }
    public void setFromdate(String fromdate) {
        this.fromdate = fromdate;
    }
    public String getTodate() {
        return todate;
    }
    public void setTodate(String todate) {
        this.todate = todate;
    }

    @Override
    public String toString() {
        return "Booking [bid=" + bid + ", cid=" + cid + ", username=" + username +
               ", fromdate=" + fromdate + ", todate=" + todate + "]";
    }

    public Booking(int cid, String username, String fromdate, String todate) {
        this.cid = cid;
        this.username = username;
        this.fromdate = fromdate;
        this.todate = todate;
    }

    public Booking() {
    }
}
