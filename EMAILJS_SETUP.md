# EmailJS Setup Guide for Fitrition

This guide will walk you through setting up EmailJS to enable email functionality for your contact form and newsletter subscription.

## 1. Create an EmailJS Account

If you haven't already, create an account at [EmailJS](https://www.emailjs.com/).

## 2. Add an Email Service

1. Go to the [Email Services page](https://dashboard.emailjs.com/admin/services)
2. Click "Add New Service"
3. Select your preferred email provider:
   - For personal use, Gmail is convenient
   - For production, consider a transactional service like SendGrid
4. Connect your account and follow the authentication process
5. Note your **Service ID** for later use

## 3. Create Email Templates

### Contact Form Template

1. Go to the [Templates page](https://dashboard.emailjs.com/admin/templates)
2. Click "Create New Template"
3. Name it "Contact Form"
4. In the "Content" tab, use the template from `assets/js/email-templates.md`
5. Save the template
6. Note the **Template ID** for later use

### Newsletter Subscription Template

1. Follow the same steps as above
2. Name it "Newsletter Subscription"
3. Use the newsletter template from `assets/js/email-templates.md`
4. Save and note the **Template ID**

### Optional: Auto-Reply Template

If you want to send automatic replies to users who contact you:
1. Create another template named "Auto-Reply"
2. Use the auto-reply template from `assets/js/email-templates.md`
3. In the EmailJS dashboard, enable the "Auto-Reply" feature and select this template

## 4. Update Your Website Code

1. Open `pages/contact.html`
2. Find and replace the following placeholders:
   ```javascript
   // Replace these values
   publicKey: "YOUR_PUBLIC_KEY",
   "YOUR_SERVICE_ID", 
   "YOUR_TEMPLATE_ID",
   "YOUR_NEWSLETTER_TEMPLATE_ID"
   ```

   With your actual values:
   ```javascript
   publicKey: "abc123def456", // Your actual public key from Account page
   "service_xxxxxxx", // Your service ID from Email Services page
   "template_xxxxxxx", // Your contact template ID from Templates page
   "template_yyyyyyy" // Your newsletter template ID
   ```

## 5. Test Your Forms

1. Fill out the contact form and submit
2. Check your inbox for the email
3. Test the newsletter subscription form in the footer
4. Verify that emails are received for both actions

## 6. Troubleshooting

If you encounter issues:

1. Check the browser console for errors
2. Verify your keys and IDs are correct
3. Make sure your email service is properly connected
4. Check the [EmailJS documentation](https://www.emailjs.com/docs/)

### Common Issues and Solutions

#### Success Email but Error Message

**Issue:** Emails are sent successfully but error messages appear to users.

**Cause:** This typically happens when you have secondary operations (like Firebase database writes) after the EmailJS operation. If EmailJS succeeds but your secondary operation fails, the entire promise chain can be rejected.

**Solution:** Separate your EmailJS and database operations in your promise chain:

```javascript
// First, send email via EmailJS
emailjs.send(
  "service_oq04ybe",
  "template_73m38z2",
  {
    from_name: name,
    from_email: email,
    subject: subject,
    message: message
  }
)
.then(() => {
  console.log("Email sent successfully");
  
  // Show success message right after email is sent
  showAlert('Thank you for your message! We will get back to you soon.', 'success');
  
  // Reset form
  form.reset();
  
  // Then try to save to Firestore as a backup, but don't affect user experience if it fails
  if (typeof saveContactSubmission === 'function') {
    saveContactSubmission(contactData).catch(err => {
      console.error('Note: Firebase backup failed, but email was sent:', err);
      // No user-visible error here since email was already sent successfully
    });
  }
})
.catch(error => {
  // Only show error if EmailJS fails
  console.error('Error sending email:', error);
  showAlert('Sorry, there was an error submitting your message. Please try again later.', 'error');
});
```

This approach ensures that database failures don't affect the user experience when emails are successfully delivered.

#### Rate Limit Exceeded

**Issue:** EmailJS returns an error about rate limits.

**Cause:** The free plan limits you to 200 emails per month and has sending rate restrictions.

**Solution:** Add proper error handling and consider upgrading your plan for production use:

```javascript
.catch(error => {
  console.error('EmailJS error:', error);
  if (error.text && error.text.includes('rate limit')) {
    showAlert('We are experiencing high traffic. Please try again later.', 'error');
  } else {
    showAlert('Sorry, there was an error sending your message. Please try again later.', 'error');
  }
});
```

#### Email Template Variables Not Working

**Issue:** Emails are sent but don't contain the expected dynamic content.

**Cause:** Your template variables don't match the parameter names you're sending.

**Solution:** Make sure the variable names in your template (like {{from_name}}) exactly match the property names in your parameters object:

```javascript
emailjs.send(
  "service_oq04ybe",
  "template_73m38z2",
  {
    from_name: name,  // Must match {{from_name}} in your template
    from_email: email, // Must match {{from_email}} in your template
    subject: subject,  // Must match {{subject}} in your template
    message: message   // Must match {{message}} in your template
  }
)
```

## Security Notes

- Your EmailJS public key is safe to expose in client-side code
- EmailJS has built-in protection against spam and abuse
- Consider adding reCAPTCHA for additional security

## Rate Limits

- Check your EmailJS plan for email sending limits
- The free plan includes 200 emails per month
- Consider upgrading for higher volume needs 