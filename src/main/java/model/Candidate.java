package model;

public class Candidate {
private int candidateId;
private int userId;
private String headline;
private String education;
private int experienceYears;
private String skills;
private String linkedInUrl;
private String gitUrl;
private String resumepath;

public String getResumepath() {
	return resumepath;
}

public void setResumepath(String resumepath) {
	this.resumepath = resumepath;
}

public Candidate() {}

public int getCandidateId() {
	return candidateId;
}

public void setCandidateId(int candidateId) {
	this.candidateId = candidateId;
}

public int getUserId() {
	return userId;
}

public void setUserId(int userId) {
	this.userId = userId;
}

public String getHeadline() {
	return headline;
}

public void setHeadline(String headline) {
	this.headline = headline;
}

public String getEducation() {
	return education;
}

public void setEducation(String education) {
	this.education = education;
}

public int getExperienceYears() {
	return experienceYears;
}

public void setExperienceYears(int experienceYears) {
	this.experienceYears = experienceYears;
}

public String getSkills() {
	return skills;
}

public void setSkills(String skills) {
	this.skills = skills;
}

public String getLinkedInUrl() {
	return linkedInUrl;
}

public void setLinkedInUrl(String linkedInUrl) {
	this.linkedInUrl = linkedInUrl;
}

public String getGitUrl() {
	return gitUrl;
}

public void setGitUrl(String gitUrl) {
	this.gitUrl = gitUrl;
}


}
