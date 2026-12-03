package model;

public class Resume {
 private int resumeId;
 private int userId;
 private String fileName;
 private String filePath;
 
 public Resume() {}

 public int getResumeId() {
	return resumeId;
 }

 public void setResumeId(int resumeId) {
	this.resumeId = resumeId;
 }

 public int getUserId() {
	return userId;
 }

 public void setUserId(int userId) {
	this.userId = userId;
 }

 public String getFileName() {
	return fileName;
 }

 public void setFileName(String fileName) {
	this.fileName = fileName;
 }

 public String getFilePath() {
	return filePath;
 }

 public void setFilePath(String filePath) {
	this.filePath = filePath;
 }
 
 
}
