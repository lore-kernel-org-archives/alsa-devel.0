Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15730606E11A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=o7RylsnN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8JE+ScH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8441F60AE4;
	Mon, 21 Dec 2026 19:10:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8441F60AE4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876619;
	bh=t2G9wCVM3RFNx/jjNO7+yzDOIASvJLdqHzqW+1H8KdY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=o7RylsnN5QA9ykkqUH+7z8VZm1ZWSJlu11i/Of1GIpqRpd7qJKVWaPTAL4pF1YUSV
	 zADwwK/8xDT9IBWXjW29AuHGLTei0IOne3W33Pq9FmeP8QCxSlL6CkubLcRL5XK+gW
	 h/Q2cTlcjieznR1d68iDFwtat2RLuDKdrNSw+TVQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C7067F89DF6; Mon, 21 Dec 2026 18:53:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 660B1F89DF4;
	Mon, 21 Dec 2026 18:53:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4B40FF80557; Sun, 20 Dec 2026 10:23:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797758636;
	b=bUlkrZ49c4xAGN0GtJxZKknhocPN6FOW1WqG6/4exVCPBWbmY2PJPzLe2vKUAZTmc7Uy
	 r4FTG7Lt8324cAK5bxe33AckWYMo80fMyFtqY/bu2LUn/gBr5flraB/NR/8T5KLfl+Cy9
	 XYrqDAFjOkQljsr+dNFLUCtJdPsU3mqklpFilbQk2/u0If9AQwtXU+AhZKGtbnYrqCrnO
	 Li1B7EfkJ36K1/GMcI5j709oI4AsBE+w2uh7kIF+nyHMZGRCYYv1/U4++w80qPVxVO/RV
	 oV3xB97VuwuxJbo1Vs3Ui6i0UwUoTYi9G8ViQLq3xJBWAJqgGOsjdTRmHZdDcoai+Bg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797758636;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=E0a/uzMZI0+Id8UEXQs6YiMyJi+aXLVDzby1TRYYR68=;
	b=h1XEaTsJmY2aNHNTimyxW7Pa2Oij77g74dr00L479MqyijEgHm6NUjrMnVX5iHSP0ugc
	 tFEKPDF1Qskf7zA7hjPlrMemTPvmLFlF0JZcX6OxshtagZ6B9HDG26YD6LPX+taC29elK
	 yiXOAJjOGnxtBWoSs0bSQtOmUGtvj9AvPzgPe32f7JzBR65dorg9/mAJXrE9FPT+PNS8w
	 7SqmY996gDYtDuhbnVJ6XjW7wj9Hsx2euQgaxGrz1QhvwWpOKhy5hTnohLKZoZwJAGXkD
	 O/GoHGmqnPP9v5TELI+da6xDZPQHlpKYX9Al35iWVt8sVzgn1dbHtw7Ky1tfUvnwDOg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=x8JE+ScH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com
 [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DF4E6F8025A
	for <alsa-devel@alsa-project.org>; Sun, 20 Dec 2026 10:23:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DF4E6F8025A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=x8JE+ScH
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6c8208ceb8dso4526887a12.1
        for <alsa-devel@alsa-project.org>;
 Sun, 20 Dec 2026 01:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797758634; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1/ZNKipkqCJ8w7jXuZWVGLjC2zvxCXXIouUVToOvYvX7xQJqtborNV7UGgqfVHwoM
         V5vT/+bpi6b4USXANGe3bHwebHpCS22zKGwV0JGGqcz7LIDjHLzizDtbCCv7bEEUGZfm
         N0niiXZUeEWtbH1+aYGXwnLC/fRaq8WV7qMmWSxD4Nqv0iPE+E0bstVjZ2FM6N9Swc3h
         v1HXnR/AqTp/gLIXMAQhaPG5ERZfQtf3XtFvs1vt5rxYzM8/PbVd2Cqi2JahuHJcMks3
         81MEh9sWt3Qnym6hB8TJH81iT7pIbsGj5qk8Ve73OU3m7hLEvdcey9P8tT/jX1nrp1qw
         sgwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Mwo1E7GzCMC3AhJ2zBZdDYgTPJZm+di7R2UTWEVBwFw=;
        fh=uPUMiSxAeEYFPGDNAOe+RU72VEEmaZXVJmYCcypey+E=;
        b=Dz+Mcm94zzep/vs/D0OB6j400HkjxOVIwwuZc520DQoSIBHvoGscReRK8k9fQVUKNE
         SheXIQ274it8t03qIm4/a/bBH0C3V0HR1Wuqt1dglpYhwYucfB+BkWZpCkU78JvSLFie
         /8N+zEPStD11yimE5zA/2/kVGR6L7Zl8PLjrm3lmkb5VOgsseLiSCQwI6jH9GPM46mDL
         xSs2dUgMMTAhhTUl/96kIF0aPiLVLTiN6QHRbwBPGvdL9M7qoM++U14osU2d30W7tfkZ
         yjgqXW3uq7+bIwVIHDuFpEXQdBUff7yNsivb9zxr5WIfCoASIPs1N0EFeuCeQMosfOYk
         lWWA==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797758634; x=1798363434;
 darn=alsa-project.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mwo1E7GzCMC3AhJ2zBZdDYgTPJZm+di7R2UTWEVBwFw=;
        b=x8JE+ScHFW1Oba8VKiX5u+vxIWvkUgxCNVTTdoUoDIOi3Z50nkLTaeD+BrKfKT8Qio
         Xf9dTjR1V32wMvRsb8Jv1i+sBHTCnNLWxvn7acgply8OSE8tCmiA6JeGahFYCVWIqTjE
         CyTgIl9SrWwT2eRYAZkaAct4B86dqNvkOk7DIVjewCvMDMVDlpNirxcJt7M8GSIPLnce
         F+ixOFdaPOLBSCYYiKO8bAaAQCc+oXA0FYwhaPXZvKm9gPTz9zuJWDMbClU12zLrya05
         5nlS8bhZl5F1eeROaUCr/AMpMb40uJXL9YjBWwSAhBEdO+LX1Vp53rjrtH0RghhP3cJg
         YdWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797758634; x=1798363434;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mwo1E7GzCMC3AhJ2zBZdDYgTPJZm+di7R2UTWEVBwFw=;
        b=QszmmjxCZjyDHgShccm2hTcY/M89pwpxMzIzmxdBav+vZFe5xl8aVNyQ4lXi6X4I8i
         gNooxLLVFs9qCQaB/Z5OoAInTD9/kEKA/4uMGU+f+4RmHM/g5ztlwBQjyVP52gHbQfM3
         CICSVUiPCMXVkUmVVFOpjoeSOY4H1LU8jqxp2EBCkL238NOLZAce1Cohy2ZAqCPMp+ht
         GouWIr7psXF0WbPSqBY9cNUXGhFbu0Gj7lutCkFP/GTcmBF/nZSF6RVvgfNSPztYoK9+
         EKe1FYFZPITNnPD8KdvEKSHpjeRL7sE2Xt7ljagSEg1iJkbWIn2NQ5XA/1qobf+CKwXx
         eDfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF0QYWjkPp4/99iEkze0Gc0DjLvQv71Gwx8C2Y/Vwrw/F/VdD4TnP/ug/zTXHfWP5urX+/Rt0jHTm9U@alsa-project.org
X-Gm-Message-State: AB4q+uF1/fSauy2st7CtKP7Ndy9RGK9GmtKv0xwsTx8jNNq5LA50Wrvw
	vNMbSMKgqivao6CSPgxGD6AkX9mqN0aLTyYGGBQfI6i2jwWdwD8fIXmkTKQi6p1gQVQ8PsAe0Ik
	YZKqv6Bm5ce3+gykn1ghMbKDjoL+DuD4XhEbnEPA=
X-Gm-Gg: AZFdTZdDfFoDTQOANwAHM5DoYCAfM5Zmy6CeulMj8BrCW1d+3D3f5hrfYYZEsrmOaaP
	B+6+N2T7v9LMoRQqpJeEXQdxqY4sN0ugRpXoPUjCJAL41cUWzYXTEQDcx7oyX+3sGAvOu4xn7kJ
	88eBIKfIWYCv9ftxvagHHeXp2M/uFHMjql/sK6JYVvsFcjooaY2DHInhhVm+HOBTe0ErKmmTMM9
	ZSPsRPO5z/Yn8MauL8ELHtlzm6AmT1sd3A7of0s0MZcviMlBX/4SSAGGRFxQCWXWQ8THhPuUR0Z
	+wLw+EA5BKYiCMaKWmdEMjuzHiS9HJJFkulPUUqSlYT//hR0c3/Z9B6Dvv/ysW/Lh4krMKXy8ee
	REiaCxhdWUWUrjubcaDhGQAmTSH9UaBorfwG4xVrRo1nVjSEoksq5MpwHlCg1BuGugHOv34XHTP
	oMICBzZANAXEg=
X-Received: by 2002:a05:6402:444c:b0:6d0:2de5:21e7 with SMTP id
 4fb4d7f45d1cf-6d02de523c0mr372069a12.38.1797758633510; Sun, 20 Dec 2026
 01:23:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CA+BmzhHabT-s1OO=5rew8c0oyw6LOa=MmsNpiKaUGXZy4eqBFg@mail.gmail.com>
 <ayP6US9oi52O6Mqn@opensource.cirrus.com>
 <e0f50d01-573a-4e77-a75e-f6bc281442f0@linux.intel.com>
In-Reply-To: <e0f50d01-573a-4e77-a75e-f6bc281442f0@linux.intel.com>
From: Marco Scardovi <mscardovi95@gmail.com>
Date: Sun, 20 Dec 2026 10:23:40 +0100
X-Gm-Features: Aa3M54pvBWuVQ2brc8Ix2HuM92m0UfVDMFe58ZAH9lqByC2K6AAkPJidOGhykug
Message-ID: 
 <CA+BmzhG9RTj15-bSzzAziPQ7EWo+68HrbTrdVhDtY_vejHz2JQ@mail.gmail.com>
Subject: Re: ASoC: Intel: soc-acpi-intel-lnl-match: Lenovo Yoga Slim 7 14ILL11
 (83R0) matches RT711 machine instead of CS42L43 - no speakers
To: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
 alsa-devel@alsa-project.org
X-MailFrom: mscardovi95@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BZCKIMGMBJZN3BDGVCSUVZSEQ2G5UKMH
X-Message-ID-Hash: BZCKIMGMBJZN3BDGVCSUVZSEQ2G5UKMH
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:34 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="UTF-8"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BZCKIMGMBJZN3BDGVCSUVZSEQ2G5UKMH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGksDQpUaGFua3MgZm9yIHRoZSBxdWljayByZXBseSBhbmQgdGhlIHBvaW50ZXJzOiBJIGhhdmUg
Zml4ZWQgaXQgaW4gYW5vdGhlciB3YXkNCmJ1dCByZXF1aXJlcyB0byBleHRyYWN0IHRoZSBBQ1BJ
IHRhYmxlcyBzbyBpdCBpcyBub3QgZmVhc2libGUgZm9yIGV2ZXJ5b25lLg0KQXMgeW91IHNhaWQg
aXQgaXNuJ3Qgb24gNy4zLnggYnV0IHdpbGwgYmUgcmVsZWFzZWQgb24gNy40IHNvIGl0J3Mgbm90
IGEgYmlnDQpkZWFsLiBJJ2xsIHdhaXQgZm9yIGl0IHdoZW4gaXQncyBvdXQuDQoNCkJlc3QsDQpN
YXJjbw0KDQpJbCBnaW9ybm8gZ2lvIDE3IGRpYyAyMDI2IGFsbGUgb3JlIDE2OjA5IFDDqXRlciBV
amZhbHVzaSA8DQpwZXRlci51amZhbHVzaUBsaW51eC5pbnRlbC5jb20+IGhhIHNjcml0dG86DQoN
Cj4NCj4NCj4gT24gMTcvMTIvMjAyNiAxNzowNSwgQ2hhcmxlcyBLZWVwYXggd3JvdGU6DQo+ID4g
T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMDQ6Mzg6MTVBTSAtMDUwMCwgbXNjYXJkb3ZpOTVAZ21h
aWwuY29tIHdyb3RlOg0KPiA+PiBIaSwNCj4gPj4NCj4gPj4gb24gYSBMZW5vdm8gWW9nYSBTbGlt
IDcgMTRJTEwxMSAobWFjaGluZSB0eXBlIDgzUjAsIGJvYXJkIExOVk5CMTYxMjE2LA0KPiA+PiBM
dW5hciBMYWtlLCBDb3JlIFVsdHJhIDcgMjY2VikgaW50ZXJuYWwgc3BlYWtlcnMgZG8gbm90IHdv
cmsgb24gTGludXguDQo+ID4+IFRoZSBtYWNoaW5lIG9mZmljaWFsbHkgc2hpcHMgd2l0aCBhIENp
cnJ1cyBMb2dpYyBDUzQyTDQzIGNvZGVjDQo+ID4+IChMZW5vdm8gUFNSRUY6ICJBdWRpbyBDaGlw
OiBTb3VuZFdpcmUsIENpcnJ1cyBMb2dpYyBDUzQyTDQzIGNvZGVjIiwNCj4gPj4gNCBzcGVha2Vy
cyB3aXRoIFNtYXJ0IEFtcGxpZmllciksIHBsdXMgdHdvIENTMzVMNTYgYW1wbGlmaWVycyBvbiBT
UEkNCj4gPj4gKHNpZGVjYXIvYnJpZGdlIGNvbmZpZ3VyYXRpb24sIGF1ZGlvIGZlZCBmcm9tIHRo
ZSBDUzQyTDQzKS4NCj4gPg0KPiA+IFRoaXMgc2hvdWxkIGFscmVhZHkgYnkgZml4ZWQgYnkgdGhp
cyBwYXRjaDoNCj4gPg0KPiA+ICBlMGNiNzMxNjUyYTFiZWJmOTYyMDg2ZjE3ZDFiN2M5ZDA2MGNi
N2Q2DQo+ID4gIHNvdW5kd2lyZTogZG1pLXF1aXJrczogRGlzYWJsZSBnaG9zdCBydDcxMSBvbiBM
ZW5vdm8gWW9nYSBTbGltIDcNCj4NCj4gb3RoZXIgWW9nYSBTbGltIDcgdmFyaWFudHM6DQo+IGh0
dHBzOi8vZ2l0aHViLmNvbS90aGVzb2Zwcm9qZWN0L2xpbnV4L3B1bGwvNjEwMw0KPg0KPiA+IEFs
dGhvdWdoIEkgZG9uJ3QgdGhpbmsgaXQgaGFzIG1hZGUgaXQgdG8gdjcuMy44Lg0KPiA+DQo+ID4g
VGhhbmtzLA0KPiA+IENoYXJsZXMNCj4NCj4gLS0NCj4gUMOpdGVyDQo+DQo+DQo=
