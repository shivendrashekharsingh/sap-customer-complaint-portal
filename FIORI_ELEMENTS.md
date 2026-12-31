# Complaint page design

The CDS root contains Subject, FileName, MimeType and Attachment. The large-object annotation links the binary field to its file name and MIME type.

## Suggested page

- Show a list of complaints with subject and status.
- On the object page, show the subject and photo attachment.
- Use the resolve action to set status R when the subject is present.

The service binding and Fiori Elements page need to be created and checked in a test tenant. Photo upload behavior depends on the service and UI release. Role-based authorization is outside this reference.
