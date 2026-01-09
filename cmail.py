import smtplib
from email.message import EmailMessage
def send_mail(to,subject,body):
    server=smtplib.SMTP_SSL('smtp.gmail.com',465)
    server.login('vineeshachilukuri@gmail.com','yhvb czys oatq hdtu')
    msg=EmailMessage()
    msg['FROM']='vineeshachilukuri@gmail.com'
    msg['TO']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    server.close()