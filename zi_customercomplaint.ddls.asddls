@EndUserText.label: 'Customer Complaint Portal'
define root view entity ZI_CustomerComplaint
  as select from zcmp_hdr
{
  key id as ComplaintId,
      subject as Subject,
      file_name as FileName,
      @Semantics.mimeType: true
      mime_type as MimeType,
      @Semantics.largeObject: { mimeType: 'MimeType', fileName: 'FileName', contentDispositionPreference: #ATTACHMENT }
      attachment as Attachment,
      status as Status,
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at as ChangedAt
}
