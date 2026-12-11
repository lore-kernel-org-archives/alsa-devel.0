Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F04606A32F
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lnCE0kUa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxpujWTj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EE52760202;
	Wed, 16 Dec 2026 18:03:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EE52760202
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440625;
	bh=Umz6Ts6HMMPLwD3GQkRnHxbzuk+EyqdKxhOA/qrvVvI=;
	h=From:Date:Subject:To:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=lnCE0kUaDdz2cdpqo72E6SzLiFwrXdrptyh4/JOSY5ZHDfdsI6UUOburJfEYoiLWZ
	 sBQ8Vt6YOgYF7JRQIUEz6QQ3+e9IFrqD6xQTE2+vcwTHTuQ8HzINqktjleFz5Dv1Mf
	 0PIe2Mp50wAd73AxdO/FQ9hC9eqWi4i0V2dXvJck=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 46109F806D3; Wed, 16 Dec 2026 18:01:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7CFEAF80C17;
	Wed, 16 Dec 2026 18:01:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F403EF80537; Fri, 11 Dec 2026 21:54:45 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797022481;
	b=LR+slyUFuHCMAfPseK2emAiyYLEQtwmB4zcywVNekDA1WJGjztT1VycQfC+FMWGRKA4w
	 COxE1lPVQQsuv1ZjnQXrlhhgXtSo7MvJ8l916lyCeFu1w4z7v9Vz0cKQRuNPa0CW1dYi8
	 evb+/2VmYRiBmf0g3BwsryOOCvJW/ldrfmENwir18z+p6V1fbN/wUpUHCcHe1qw244YDN
	 EiVSplpZQ59ua2AJfOWy9GMw5o31Ub4OQQf7UvwQf5U/A8Ds6WfulV+JukZVwHz+WgYgx
	 Ob59gXuBR6fYTvfYYKM4Z9mIWXk2NMAQaJEgi58s54/IVPQ/vKmoKsuQ2wh9W01/CRg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797022481;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=f654RXazrgunpFpm2B7qRJCO5XGXSlCLubWuMoYhTAM=;
	b=HL0m+N4vlhjVOVTm/O/enuXvL8fQGvXRM93kMcj78qoBTCQtVAgJX5EclHs8zMYiPYGo
	 N7hXBPI4AAwOwvyIkueqRE1nvwb4P/a3q39Kr8d59yUwIQb/19KUwXDOrycArpAsNVdW7
	 Wd8SJXMesMfbwN+A/boUBVQZ5ZnUS6fIRDHz89T0QV84eGNQVAco3inaI9mKm9fNVKlwc
	 U97L9ZPvsaMe09zQGY9gyYPFajxDEIJxUu5JT4garUKninlvdWZ3fQ1p32PN39zyBnr29
	 lnbX4WGQgHo8Dk5zpa7+ka8fw6yZ7GssH0S/4WB1BN+Jx8EXyIwoJPt3fJMld+6LHNw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PxpujWTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7A3F8F8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 21:54:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7A3F8F8001D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PxpujWTj
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso10408587b3.2
        for <alsa-devel@alsa-project.org>;
 Fri, 11 Dec 2026 12:54:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797022479; cv=none;
        d=google.com; s=arc-20260327;
        b=C4IpDjPg9I7PnSxA1I9hb1gcg8PPQvWryc2R4zQ6y0hdTYjRahnyVCH8sOBMhzOybR
         3eQkR/rWaXgLIOggkWDsyddUPN01VE/4aUb9bvIKkUi/vkzDKixzoY1BL803Axp96naI
         AhS7+7WZyiswjTMVM1mPdJQNwcNAPUDrvvKhHGRMpyYDDQ2ue3uHHZx4EwEWT2Sqfzy6
         7QZhV/OZuyBBJNJtNwLoxUmvQjLoabqlwpxTH+28uMyJm7suxQDnOkQsTI4sg18h+lCz
         MuVBPqztw2UE7FckyujXwiKsITK26FY1GNFxAWHZjmZQcjRef0Gg6fDYKT5/jaQaUPrt
         CkmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/xGN9Ce8Zqd/shss/Ze2IdTMnH3TPOlLaBps0qn2vZ0=;
        fh=s1h8N4U4ASgl2diPi2yKjEmsLSTuwbZjYBDYrAXLUvw=;
        b=MWaBpiiw93Wo9cPpT95Oj5RLyEF4K2XC06vsQFKfVXQ5aZvNHC8jM3n34nGkvrqPl5
         C4x7LKxqhWpT8xHmPIt8P8Ye+nlVhEJt8GhY/CDF0RW+OTJ84qZK3ztcI/cqxwlAP8+N
         loiQp33+UKa52G+HNbb53a2o2oyXNzIIBIEH59RpH4TDgzaqJ/c6CAtBKvW/wIvTSjjx
         FxT961LGkvV9NzKhULSqO5cqfmRTrJAbP1bSfK6uPExtJ4k00/sGAiey6Jlu/eYz6iFZ
         WddJqwyiYCnIlvXLHo34ED+6FaOCX82Odwgl3+BrhLxA0/aDCIC75ZOQNZBRckVjcI1o
         FqSw==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022479; x=1797627279;
 darn=alsa-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/xGN9Ce8Zqd/shss/Ze2IdTMnH3TPOlLaBps0qn2vZ0=;
        b=PxpujWTjplIn2HLEj80oVVjvRg561/nXvgkyKVybqglNJl2Fs79QMm+91XDw/Ua7IV
         nNXRo0Oi29bVauCq7vNiGh2I6Hq0RwYPOcslvbUOjsQcAEE/zaiLRM4MUAXj0lIb/LUW
         /nB+HUSqQmw1ka7vXhReKzom5cjf+rduQzKKtOzIOH4OPuhug33+A+teP6RtLJ5GnrSk
         7VLZI+UDgNxE4MvkXv1JR+RnXwZA+gzerzQ/uYkfOl63sME5RMT/ycWx7DqcEWHOX9cz
         b29EGZfAGCZOc+aP+TorPy9rD3mDYQf6N4Qc6+UjGUnuZ3XUPiRjtShPpaMTydHg67sP
         NaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022479; x=1797627279;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xGN9Ce8Zqd/shss/Ze2IdTMnH3TPOlLaBps0qn2vZ0=;
        b=16v47aCg+95vqL3INXpH52UwUZ/oA/zEkLdtyMuUkRaCUC0AZAHmRihFANbGpu0oDM
         Pp2rGZwh46BtCetkJmZ8dzTqSHfM2KIz0rnArySTSftmdBFJHt8pv5U9qm0Z1vbsAMO9
         KSmCKGURhRR0+UPSWVILBQMDe+VaWaulBPIQxd1O2ig9fDuix8LYrouZy+vO6sjtQAMt
         5dsjpgXfdIehPfGokdXn5Zq0WE94HYh0G9MiRH6ByDkBHcf7xrU6X/wcfKpmZBQV+CTm
         553GXfuDkjtwIQ1eFvpyaZKKT2BD5omw1sHRnY7fHthnHn4FNnZ2KMBIwtvk4ttSkWsO
         OtDA==
X-Gm-Message-State: AB4q+uHmnes1zFJq2+GJ6bwLH4GpONYixjhy3HiIoKWc00hQcai9qw17
	zBbz4rzdeUFNp42RfdyK5tjrkeeV1FYdWpJsvpeDtPf3gEAewn8YjGrxjUeABOw0wT0m7LxMH96
	rOijBc3TPUDOOfhwB+urGPj934ABas9lXTlQR
X-Gm-Gg: AZFdTZcTNcHFFMr1g6vSQ4XHMMCUyUifj8cn94vXPEyT7S1PlcaS16q0NwhJeHcT01n
	83shOW/sntmAB1lzGXYn/MAUqT0PSMdqbnwdh2Y+iXOYWQu+Tvxlz3a4FJpP1YbJuYSbdZsDuRw
	rIfA9v97j/zgjjYDdq9q8pSZ3qXv3pMF5b1Szq/vQd78tLUMjm2jotMrSN6oz3X6N3s7Y5Vph5o
	9snwz8XVIMXtDtt9mmMguS/mhnnS27OpCPCN7XkX+j9C6Jb1zCIaZ413lTDtyw8BJXaFb4WIWzh
	1E2pefEIQ81EWoNAdO71J/QVvVO+qyzlo4Dj7V+/RU/MhNm7nibaUsF3NGReuLdPuu3IG/P6uTZ
	G6GJp6L1VnmB2j3CZIvTO6fSopc5MY8rdnl0foSq9v2FHO8lswnC4UP0=
X-Received: by 2002:a05:690c:e20c:10b0:8b4:e51a:c4f7 with SMTP id
 00721157ae682-8b75eb19150mr12814897b3.60.1797022478860; Fri, 11 Dec 2026
 12:54:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?S2FjcGVyIFfEhcW8?= <wazkacper0@gmail.com>
Date: Fri, 11 Dec 2026 21:54:26 +0100
X-Gm-Features: Aa3M54qbgVpJ9AE43cp9FYi_IQ0tTYCaP0i_JWOP_E0M32TGS5ZTwX8RDWefE50
Message-ID: 
 <CABHLFTOYcydMhm0fLod3HS8WB1E_wuE009CAGiUON1LLtPNYdw@mail.gmail.com>
Subject: [Quirk Request] ALC269VC internal speakers silent on TECNO MEGABOOK
 T14 Air AMD (subsystem 1f5c:0023)
To: alsa-devel@alsa-project.org
X-MailFrom: wazkacper0@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: WEOZUNCLEBCO64SGW6DAETYZPPG5Z5XX
X-Message-ID-Hash: WEOZUNCLEBCO64SGW6DAETYZPPG5Z5XX
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:11 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="UTF-8"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WEOZUNCLEBCO64SGW6DAETYZPPG5Z5XX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

RGVhciBBTFNBIGRldmVsb3BlcnMsDQoNCkkgYW0gd3JpdGluZyB0byByZXBvcnQgYSBtaXNzaW5n
IHF1aXJrIGZvciB0aGUgaW50ZXJuYWwgc3BlYWtlcnMgb24gYSBURUNOTw0KTUVHQUJPT0sgVDE0
IEFpciBBTUQgbGFwdG9wIHVzaW5nIHRoZSBSZWFsdGVrIEFMQzI2OVZDIGNvZGVjLiBUaGUgc291
bmQNCmNhcmQgaXMgZGV0ZWN0ZWQgY29ycmVjdGx5LCBhbmQgaGVhZHBob25lcy9CbHVldG9vdGgg
YXVkaW8gd29yayBmaW5lLCBidXQNCnRoZSBidWlsdC1pbiBzcGVha2VycyBwcm9kdWNlIG5vIHNv
dW5kLg0KDQoqSGFyZHdhcmUgZGV0YWlsczoqDQoNCiAgIC0NCg0KICAgTGFwdG9wIG1vZGVsOiBU
RUNOTyBNRUdBQk9PSyBUMTQgQWlyIEFNRA0KICAgLQ0KDQogICBNYW51ZmFjdHVyZXI6IFRFQ05P
IE1vYmlsZSBMaW1pdGVkDQogICAtDQoNCiAgIENvZGVjOiBSZWFsdGVrIEFMQzI2OVZDDQogICAt
DQoNCiAgIFZlbmRvciBJRDogMHgxMGVjMDI2OQ0KICAgLQ0KDQogICBTdWJzeXN0ZW0gSUQ6IDB4
MWY1YzAwMjMNCiAgIC0NCg0KICAgUmV2aXNpb24gSUQ6IDB4MTAwMjAzDQogICAtDQoNCiAgIEtl
cm5lbDogNy4yLjExLTMwMC5mYzQ1Lng4Nl82NA0KICAgLQ0KDQogICBEaXN0cmlidXRpb246IEZl
ZG9yYSByZWxlYXNlIDQ1IChGb3J0eSBGaXZlKQ0KDQoqUHJvYmxlbSBkZXNjcmlwdGlvbjoqDQph
cGxheSAtbCBzaG93cyB0aGUgYW5hbG9nIGRldmljZSBjb3JyZWN0bHk6DQoNCmNhcmQgMTogR2Vu
ZXJpY18xIFtIRC1BdWRpbyBHZW5lcmljXSwgZGV2aWNlIDA6IEFMQzI2OVZDIEFuYWxvZw0KW0FM
QzI2OVZDIEFuYWxvZ10gIFN1YmRldmljZXM6IDEvMSAgU3ViZGV2aWNlICMwOiBzdWJkZXZpY2Ug
IzANCg0KSG93ZXZlciwgc3BlYWtlci10ZXN0IC1jIDIgLXQgd2F2IHByb2R1Y2VzIG5vIHNvdW5k
IGZyb20gdGhlIGludGVybmFsDQpzcGVha2Vycy4gVGhlIGhkYS12ZXJiIG91dHB1dCBmb3IgcGlu
IDB4MWIgKHRoZSBsaWtlbHkgc3BlYWtlciBwaW4pIHNob3dzOg0KDQpOb2RlIDB4MWIgW1BpbiBD
b21wbGV4XSB3Y2FwcyAweDQwMDU4ZjogU3RlcmVvIEFtcC1JbiBBbXAtT3V0ICBBbXAtT3V0DQpj
YXBzOiBvZnM9MHgwMCwgbnN0ZXBzPTB4MDAsIHN0ZXBzaXplPTB4MDAsIG11dGU9MSAgQW1wLU91
dCB2YWxzOg0KWzB4ODAgMHg4MF0gIFBpbmNhcCAweDAwMDAzNzM0OiBJTiBPVVQgRGV0ZWN0DQoN
ClRoZSBhbXBsaWZpZXIgb3V0cHV0IGFwcGVhcnMgbXV0ZWQgKDB4ODApLCBhbmQgbWFudWFsIGhk
YS12ZXJiIGNvbW1hbmRzIHRvDQp1bm11dGUgaXQgZGlkIG5vdCBoZWxwLg0KDQoqUmVsZXZhbnQg
Y29udGV4dDoqDQpBIHZlcnkgc2ltaWxhciBpc3N1ZSBoYXMgYmVlbiByZXBvcnRlZCBmb3IgdGhl
IFRFQ05PIE1lZ2Fib29rIEsxNlMgQU1EDQooc3Vic3lzdGVtIDFmNWM6MDAxOCwgc2FtZSBBTEMy
NjlWQyBjb2RlYykgb24gRmVkb3JhIDQ0LiBUaGF0IHJlcG9ydCBhbHNvDQpjb25jbHVkZWQgdGhh
dCBhIGRlZGljYXRlZCBxdWlyayBpcyBtaXNzaW5nIGZvciBURUNOTyBsYXB0b3BzIHdpdGggdGhp
cw0KY29kZWMuIEkgYmVsaWV2ZSBteSBkZXZpY2UgKDFmNWM6MDAyMykgbGlrZWx5IHJlcXVpcmVz
IGEgc2ltaWxhciBmaXguDQoNCkkgaGF2ZSBhdHRhY2hlZCB0aGUgZnVsbCBhbHNhLWluZm8uc2gg
b3V0cHV0IGZvciB5b3VyIHJlZmVyZW5jZS4gUGxlYXNlIGxldA0KbWUga25vdyBpZiB5b3UgbmVl
ZCBhbnkgYWRkaXRpb25hbCBkZWJ1Z2dpbmcgaW5mb3JtYXRpb24uDQoNClRoYW5rIHlvdSBmb3Ig
eW91ciB0aW1lIGFuZCBmb3IgbWFpbnRhaW5pbmcgQUxTQS4NCg==
