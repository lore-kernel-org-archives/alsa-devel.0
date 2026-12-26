Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C72606A31A
	for <alsa-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=YRSKGtv4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id AF97D60202;
	Sat, 26 Dec 2026 15:59:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz AF97D60202
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798297183;
	bh=d3KAN45xv4S2zB2WFuV+bIcBZB2wUjH+JS6ccnXR5O0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=YRSKGtv43WWhiVi5Xj7zsZ5vKGPPtkYIchJs3NbEaMWKt2xjACbxAYHVlZKIQGiRe
	 qDxYM/fd+gc8e8L4oweuZAA4TmbZPlKBCl1WFzBYN2uhs1/m02MzH1MHlOcjehxU4U
	 XQX7AjsI+tZ1q1f9xk5Aw7PWJCIQyC22Yg/9bNaM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A9E60F805FC; Sat, 26 Dec 2026 15:59:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7271AF805F8;
	Sat, 26 Dec 2026 15:59:09 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 151FDF805C7; Sat, 26 Dec 2026 15:59:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798297143;
	b=Om8os9OCswF4lXGHmEpQ36y0/xqkcwMco67KU47NajY/mufmbkOSInHLW1qtUJdo7U/r
	 T7hRftIVGBX+yPCBQIRcyXw+LfC2fjfmLjsdh/EiRMSN49R2nu1rj055wTGqBE7rxj5Di
	 KXYKF1nw90lC5GKZjYsh26DBSsvFb3a0M0Z13jtNgG6zJKS2/+5fqCHRxj4gzsfC0Wmky
	 IX2WL8LxMEwW6ypb6eBp7gaAmLM207jE5DpvsRGfG7eIWljTEIrdw4QQYfhpIe0Vy1TL4
	 7phI6aT3gdZ3EmhzHdGd7EGXuVP3Aleo3MfFIDNGRxqu2V+4I5CwsSvxCm+gUdGJMGA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798297143;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=d3KAN45xv4S2zB2WFuV+bIcBZB2wUjH+JS6ccnXR5O0=;
	b=TSPSbZN3AeiQ0Q87VwYl0n1edJgCIVZ5LWUpIXmWy5IriewPGfQ0jYp7R6rVNcBv6OQZ
	 dufJdK8QMX8NQ+q7vIIVekkYncn92oJ4sYa1JNQDouo7Of83unnOQcjU3QDmCBeUeaWZD
	 YUUsyTSBiG2faRtkAc4sC1rnryesu1BwDGFpAf5wUNWB+7lNoZzeONJ2RKmLWT6KX6dog
	 Z9yOrPyTYeVzdlFZ0oTbxmQyyN7Q+va+GZH36n7PmpxnqxFcCwL3C+HUBIylrMD9QwpBP
	 AP5IsSZQHRpikCvB6IP98ZWtHjaKRCR6P7GUPc/JwNyqVXcIb/aDJr5GjD8zk1dI0vQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 51238F80020
	for <alsa-devel@alsa-project.org>; Sat, 26 Dec 2026 15:59:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 51238F80020
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f4d5b9032d6800-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/977@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/977@alsa-project.org>
Subject: ucm2: USB-Audio: Yamaha ZG02 - fix the capture channels
Date: Sat, 26 Dec 2026 15:59:04 +0100 (CET)
Message-ID-Hash: TL5UEUBG5WTFVXOSJ5UCMWDFYVANV23K
X-Message-ID-Hash: TL5UEUBG5WTFVXOSJ5UCMWDFYVANV23K
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TL5UEUBG5WTFVXOSJ5UCMWDFYVANV23K/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5Nzcgd2FzIG9wZW5lZCBm
cm9tIFBvbnN1a2UwNzoKClRoZSBtaWNyb3Bob25lIGFuZCB0aGUgc3RyZWFtaW5nIG1peCBvZiB0
aGUgWWFtYWhhIFpHMDIgKDA0OTk6MTUxNikgcHJvZmlsZSBhcmUgc3dhcHBlZCBvbiBrZXJuZWxz
IHdpdGggMjI0OWIwMzgzNDY3ICgiQUxTQTogdXNiLWF1ZGlvOiBTa2lwIHBhY2tldCBoZWFkZXIg
aW4gWWFtYWhhIFpHMDIgY2FwdHVyZSBzdHJlYW0iKTogYXBwbGljYXRpb25zIHRoYXQgdXNlIHRo
ZSBtaWNyb3Bob25lIHJlY29yZCB0aGUgZ2FtZSBhbmQgY2hhdCBhdWRpbyBpbnN0ZWFkLgoKVGhp
cyBjaGFuZ2VzIHRoZSBtaWNyb3Bob25lIHRvIGNhcHR1cmUgY2hhbm5lbHMgMC0xIGFuZCB0aGUg
c3RyZWFtaW5nIG1peCB0byAyLTMuIFRoZSBtYXBwaW5nIGluICM5MDMgbWF0Y2hlcyBrZXJuZWxz
IHdpdGhvdXQgdGhhdCBjb21taXQsIHdoZXJlIHRoZSBwYWNrZXQgaGVhZGVyIGlzIHJlYWQgYXMg
YXVkaW8gYW5kIHNoaWZ0cyB0aGUgc2FtcGxlcyBieSB0d28gY2hhbm5lbHMuCgoqKktlcm5lbCBk
ZXBlbmRlbmN5OioqIHRoYXQgY29tbWl0IGlzIGluIExpbnVzJyBtYXN0ZXIgYW5kIGV4cGVjdGVk
IGluIExpbnV4IDcuNSwgYnV0IG5vdCBpbiA3LjQuIFdpdGhvdXQgaXQsIHRoZSBzdHJlYW1pbmcg
bWl4IGlzIGRpc3RvcnRlZCwgYW5kIHRoaXMgY2hhbmdlIHdvdWxkIHN3YXAgdGhlIHR3byBkZXZp
Y2VzLiBTbyBJIHRoaW5rIHRoaXMgc2hvdWxkIGJlIG1lcmdlZCBhZnRlciBMaW51eCA3LjUgaXMg
cmVsZWFzZWQuCgpUZXN0ZWQgd2l0aCBhIFpHMDIgb24gTGludXMnIG1hc3RlciAoYTc5NTQzYzEw
YjIwKSwgYWxzYS1saWIgMS4yLjE2LjEgYW5kIFBpcGVXaXJlIDEuNi44LCBieSBwbGF5aW5nIGEg
dG9uZSBvbiBlYWNoIEdhbWUgYW5kIENoYXQgY2hhbm5lbCwgdGhlbiBzcGVha2luZyBpbnRvIHRo
ZSBtaWNyb3Bob25lLCBhbmQgcmVjb3JkaW5nIGJvdGggaW5wdXRzLiBUaGUgdHdvIHdlcmUgc3dh
cHBlZCBiZWZvcmUgdGhpcyBjaGFuZ2UgYW5kIGFyZSBjb3JyZWN0IHdpdGggaXQuCgpGb3IgdGhl
IHRlc3QsIGEgV2lyZVBsdW1iZXIgcnVsZSBzZXQgYXVkaW8uZm9ybWF0IHRvIFMzMkxFLiBJdCBp
cyBuZWVkZWQgdW50aWwgdGhpcyBwYXRjaCBpcyBtZXJnZWQ6Cmh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC8yMDI2MTIyNjEzMzYwMy40MjgxMjItMi15YW1hbmUwN3luY3RAZ21haWwuY29tLwoK
8J+kliBHZW5lcmF0ZWQgd2l0aCBbQ2xhdWRlIENvZGVdKGh0dHBzOi8vY2xhdWRlLmNvbS9jbGF1
ZGUtY29kZSkKClJlcXVlc3QgVVJMICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0
L2Fsc2EtdWNtLWNvbmYvcHVsbC85NzcKUGF0Y2ggVVJMICAgICA6IGh0dHBzOi8vZ2l0aHViLmNv
bS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZi9wdWxsLzk3Ny5wYXRjaApSZXBvc2l0b3J5IFVS
TDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mCg==
