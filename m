Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC10606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=bukDglyB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 91D9D60202;
	Fri, 11 Dec 2026 23:11:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 91D9D60202
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797027105;
	bh=AMEhvsMOPSpciUBLc4OIS7U/OP7CESAXPtmgkB0Ur0o=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=bukDglyBgD33y9CWIHmTEBDhEyh3UxizgItBu+ykBI0MgATLdFNkzW358L7lO0rXe
	 cMIy52woXWkT3+rKafIQ+TWFcx4IgEjOhJzljGbqA/wQ5QMwkoa2Z2lks5Z3gYqxk4
	 EOZgX7gKkUOAHXbBAVP1jMnYzAQPaiRs7nlkd+VE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 605DCF806C5; Fri, 11 Dec 2026 23:11:10 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 14619F806BF;
	Fri, 11 Dec 2026 23:11:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 95048F80537; Fri, 11 Dec 2026 23:11:05 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797027065;
	b=Edk69rNpHPvuayXmaLq6qgSHKurWMnZdn2iJYIfPx4ImHFMB2QNuIFN63Vp30/4fy77k
	 cBHOSBhMWUflD8Gwl6blv926zpb9sNDDo3BmBzxILjIsbd1cDhnjg/qIuCxK0FTiC84Sk
	 KNH2XpKyg7upGkUFBjeehOiwog2VDicsGx7r0Y5IsUc5nBuqv4kJ3flbnprbr54otki4x
	 NDgZsJstIr66D8VLI4XSJTYfnzk0J3m8M+He/kzQ0kVvppz5Zfj/rFvzewGpgjL+v8AAP
	 Me9N23c2OgfoMJ9T5cNBcpOvqeXeKhVtsI8YEFJ3IUVrOg5VDrZv8MaNO03cKECualg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797027065;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=AMEhvsMOPSpciUBLc4OIS7U/OP7CESAXPtmgkB0Ur0o=;
	b=NAHwhc8a0IBMULDZg+jkujwEfIv8/c5vcsHl5W2mYakm7On9I2K618LHv/5fcLmFBLAc
	 2O0GaVxyh6SHj0izo6BUNA4qtU/f0vGclarzCaa9JNsxSQw4l9JU8L7t2kwPwsAfLWZGU
	 kC631QFi0WjpwYagi9pWL9XRJX5IL/KaMrBV4Xhav6rWRikHnXHs+rgg4mJSi/FTTP5zn
	 bdpccdK6CHl/E8tZtUgdOuiaGnfAqx7LF6s0dokPHr6Qbci3cjfoEWI0mPPqQatFCO9V2
	 cYIetK9X8xYTW7geXAcgg/ElYN3/T8YM1tIHlyd8jkqg9ck8S3PGObVXZblHpDznf7g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id E6B81F800D0
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 23:11:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E6B81F800D0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f05297d6257f00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/952@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/952@alsa-project.org>
Subject: Add ALSA UCM2 profile for the Audient EVO8 USB audio interface
 (`2708:0007`)
Date: Fri, 11 Dec 2026 23:11:05 +0100 (CET)
Message-ID-Hash: GHMPGQMWIFOWS4OHVSYBR4W43N5U7ZAK
X-Message-ID-Hash: GHMPGQMWIFOWS4OHVSYBR4W43N5U7ZAK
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GHMPGQMWIFOWS4OHVSYBR4W43N5U7ZAK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NTIgd2FzIGVkaXRlZCBm
cm9tIEpNV2Fsa21hbjoKCkEgZmV3IG1vbnRocyBhZ28gSSB0cmllZCBjcmVhdGluZyBhIHNwbGl0
IGZpbGUgZm9yIHRoZSBBdWRpZW50IGV2bzggYW5kIEBtb3RvbGF2IHJlY29tbWVuZGVkIG1lIHRv
IHBvbGlzaCBpdCBhbmQgbWFrZSBpdCBhIGZ1bGwgY29tbWl0LiBTbyBoZXJlIEkgYW0gYWZ0ZXIg
YSBiaXQgb2YgYSByaWRlISBJJ3ZlIHRyaWVkIHRoaXMgZm9yIGEgY291cGxlIG9mIGRheXMgd2l0
aCBteSBoYXJkd2FyZSBhbmQgaGF2ZW4ndCBoYWQgYW55IHByb2JsZW0gd2hhdC1zby1ldmVyIHRo
dXMgZmFyLiBBbnkgcmVjb21tZW5kYXRpb25zIHBsZWFzZSBsZXQgbWUga25vdywgYW5kIEkgaG9w
ZSB0aGlzIGhlbHBzIGEgbG90IG1vcmUgcGVvcGxlCgojIyMgU3VtbWFyeQoqIFJlZ2lzdGVycyBg
VVNCMjcwODowMDA3YCBpbiBgdWNtMi9VU0ItQXVkaW8vVVNCLUF1ZGlvLmNvbmZgIHBvaW50aW5n
IHRvIGBBdWRpZW50L0F1ZGllbnQtRVZPOC0wMDA3LmNvbmZgLgoqIEFkZHMgYHVjbTIvVVNCLUF1
ZGlvL0F1ZGllbnQvQXVkaWVudC1FVk84LTAwMDcuY29uZmAgd2l0aCBgSGlGaWAgc3BsaXQtUENN
IHJvdXRpbmcgYW5kIGBEaXJlY3RgIDZ4NiB1c2UtY2FzZSBzdXBwb3J0LgoqIEFkZHMgYHVjbTIv
VVNCLUF1ZGlvL0F1ZGllbnQvQXVkaWVudC1FVk84LUhpRmktMDAwNy5jb25mYCB3aXRoIGBTcGxp
dFBDTWAgbWFjcm9zIGZvciA2LWNoYW5uZWwgcGxheWJhY2sgYW5kIDYtY2hhbm5lbCBjYXB0dXJl
LgoKIyMjIEhhcmR3YXJlIENoYW5uZWwgTGF5b3V0ICg2LWluIC8gNi1vdXQpCiogKipQbGF5YmFj
ayAoYEhpRmlgKToqKgogICogYEhlYWRwaG9uZXMxYCAoQ2ggMOKAkzEpOiBPdXRwdXRzIDHigJMy
IChNYWluKQogICogYEhlYWRwaG9uZXMyYCAoQ2ggMuKAkzMpOiBPdXRwdXRzIDPigJM0IChBbHQp
CiAgKiBgTGluZTFgIChDaCA04oCTNSk6IExvb3BiYWNrIE91dAoqICoqQ2FwdHVyZSAoYEhpRmlg
KToqKgogICogYE1pYzFg4oCTYE1pYzRgIChDaCAw4oCTMyk6IE1vbm8gTWljIC8gTGluZSAvIElu
c3RydW1lbnQgaW5wdXRzIDHigJM0CiAgKiBgTGluZTJgIChDaCA04oCTNSk6IFN0ZXJlbyBMb29w
YmFjayBJbgoqICoqRGlyZWN0IChgRGlyZWN0YCk6KiogUmF3IDYtY2hhbm5lbCBwbGF5YmFjayBh
bmQgY2FwdHVyZSBhY2Nlc3MuCgojIyMgVGVzdGluZwoqIFRlc3RlZCBvbiByZWFsIGhhcmR3YXJl
IHdpdGggYGFsc2F1Y21gIGFuZCBQaXBlV2lyZSAoYHdwY3RsIHN0YXR1c2ApIGFjcm9zcyBwbGF5
YmFjayBhbmQgY2FwdHVyZSBkZXZpY2VzLgoKPGRldGFpbHM+CjxzdW1tYXJ5PmFsc2EtaW5mby5z
aCBvdXRwdXQgKEF1ZGllbnQgRVZPOCAyNzA4OjAwMDcpPC9zdW1tYXJ5PgoKW2V2bzgtYWxzYS1p
bmZvLnR4dF0oaHR0cHM6Ly9naXRodWIuY29tL3VzZXItYXR0YWNobWVudHMvZmlsZXMvMzYyNDQz
NDEvZXZvOC1hbHNhLWluZm8udHh0KQoKUmVxdWVzdCBVUkwgICA6IGh0dHBzOi8vZ2l0aHViLmNv
bS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZi9wdWxsLzk1MgpQYXRjaCBVUkwgICAgIDogaHR0
cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mL3B1bGwvOTUyLnBhdGNo
ClJlcG9zaXRvcnkgVVJMOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNt
LWNvbmYK
