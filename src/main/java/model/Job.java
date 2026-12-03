package model;

public class Job {
private int jobId;
private int recruiterId;
private int companyId;
private String title;
private String description;
private String location;
private String salary;
private int experienceReq;
private String status;
private String companyName;
public String getCompanyName() {
	return companyName;
}

public void setCompanyName(String companyName) {
	this.companyName = companyName;
}

public Job() {}

public int getJobId() {
	return jobId;
}
public void setJobId(int jobId) {
	this.jobId = jobId;
}
public int getRecruiterId() {
	return recruiterId;
}
public void setRecruiterId(int recruiterId) {
	this.recruiterId = recruiterId;
}
public int getCompanyId() {
	return companyId;
}
public void setCompanyId(int companyId) {
	this.companyId = companyId;
}
public String getTitle() {
	return title;
}
public void setTitle(String title) {
	this.title = title;
}
public String getDescription() {
	return description;
}
public void setDescription(String description) {
	this.description = description;
}
public String getLocation() {
	return location;
}
public void setLocation(String location) {
	this.location = location;
}
public String getSalary() {
	return salary;
}
public void setSalary(String salary) {
	this.salary = salary;
}
public int getExperienceReq() {
	return experienceReq;
}
public void setExperienceReq(int experienceReq) {
	this.experienceReq = experienceReq;
}
public String getStatus() {
	return status;
}
public void setStatus(String status) {
	this.status = status;
}


}
