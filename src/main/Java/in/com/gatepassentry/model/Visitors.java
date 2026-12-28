package in.com.gatepassentry.model;
public class Visitors {
    private int visitorid;
    private String visitorname;
    private String mobile;
    private String persontomeet;
    private String flatnumber;
    private String createdat;
    private String visitor_status;
    private String visitortype;
    public String getVisitortype() {
        return visitortype;
    }
    public void setVisitortype(String visitortype) {
        this.visitortype = visitortype;
    }
    public String getPurpose() {
        return purpose;
    }
    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }
    private String purpose;
    public int getVisitorid() {
        return visitorid;
    }
    public String getVisitor_status() {
        return visitor_status;
    }
    public void setVisitor_status(String visitor_status) {
        this.visitor_status = visitor_status;
    }
    public void setVisitorid(int visitorid) {
        this.visitorid = visitorid;
    }
    public String getVisitorname() {
        return visitorname;
    }
    public void setVisitorname(String visitorname) {
        this.visitorname = visitorname;
    }
    public String getMobile() {
        return mobile;
    }
    public void setMobile(String mobile) {
        this.mobile = mobile;
    }
    public String getPersontomeet() {
        return persontomeet;
    }
    public void setPersontomeet(String persontomeet) {
        this.persontomeet = persontomeet;
    }
    public String getFlatnumber() {
        return flatnumber;
    }
    public void setFlatnumber(String flatnumber) {
        this.flatnumber = flatnumber;
    }
    public String getCreatedat() {
        return createdat;
    }
    public void setCreatedat(String createdat) {
        this.createdat = createdat;
    }
}
