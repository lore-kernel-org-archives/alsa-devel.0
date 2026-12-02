Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D905D606A330
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=B45omjK0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4C8B460302;
	Thu,  3 Dec 2026 00:31:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4C8B460302
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796254278;
	bh=l+4QQzm5ltbM8zvjbewD9o043//iT4Ga+kIazUmHXeI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=B45omjK0IavcBoiwziLiZv3NZ2Ycxzjnktr1jg+35C4pBrg7qCX0doNLxNcD4zcWO
	 O0bM67orFVjWQ9eADDwkPn7aDgkctFV6aUw+3zcpuvA64nU0yxyuHPYfwH8zyJYAtz
	 E0P68Cq6FBAPnhSAw+Xu+zR7wPkvYKIZ3/Mjtp/A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2B863F80601; Thu,  3 Dec 2026 00:30:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 73EEFF805F3;
	Thu,  3 Dec 2026 00:30:45 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73708F80552; Thu,  3 Dec 2026 00:30:36 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796254232;
	b=IMp6BtapMBhE63NvDmPSeQR3zPU4gI9EaGtWPgxcALRbB0o8N3OdPoHKht2TGaHLkLsY
	 NB23IJjxkU5pZw+f1noOD8sryG9d88atVlyBKQjI7qZPjVR+s4p9D6ALlpQBJjKsD1BhA
	 s8Q2IpjzxycXCmKTrJBETgfmessQ3dJynA+T7oYbHaV3SYGBtF95z/1/WuNB60dkgrvob
	 5pbGkG79TKkdbpws/leAStKRIQAWZQJvXsBek6pZvukYuM31gKRBpEnRugBqXMWzZhNAr
	 CdqyzHuWal1hgs3oJ0EPtdaJfQ2jj0zHO5mkMYTp3/u46TLqTH6pbmizETPkVTG5MaQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796254232;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=l+4QQzm5ltbM8zvjbewD9o043//iT4Ga+kIazUmHXeI=;
	b=XsZ7JsdPpijiHO0z99tVaFaKDNSxObkL8NUa6bxzJkwuYglsFusN3WWyEk2ocVG+KedM
	 hwUVUu0YfnjU6eQXPAaSAaAnO9fP3RPsSxfZN4LnaNffI4MI0wJPnRg1mhsC+CIr9flzI
	 3K+GeKbpoCM9lN6y5ho/B4zKcJUpTBD65jYKUVe9E9sh0HQK0CkoAHPMtQ3Tj6ZStLxi5
	 buWioBYTB2yAqLIm6amZlydhzvH8EsDZAN0Hqjie3mcyNxxQM9IjZ06Uut/lqRvnoJtTc
	 eo/ODUTtzn2qcJ840NV2ZLRv6njIZg82K8wcni87/DUCWPBIBaNxH33xd9+xHuA923g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id B0B72F80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 00:30:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B0B72F80217
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ed93b4ae48d000-webhooks-bot@alsa-project.org>
In-Reply-To: <18ed93b4ae1ae600-webhooks-bot@alsa-project.org>
References: <18ed93b4ae1ae600-webhooks-bot@alsa-project.org>
Subject: Pulse PCM: stale notification pipe can cause repeated poll wakeups
 without readiness
Date: Thu,  3 Dec 2026 00:30:36 +0100 (CET)
Message-ID-Hash: OJYWN4YKRV476Z434MT4UCCN5UCPG7YK
X-Message-ID-Hash: OJYWN4YKRV476Z434MT4UCCN5UCPG7YK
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OJYWN4YKRV476Z434MT4UCCN5UCPG7YK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtcGx1Z2lucyBpc3N1ZSAjNjkgd2FzIG9wZW5lZCBmcm9tIGFpYmFy
ejoKCkEgY2FuZGlkYXRlIGZpeCBmb3IgYSByZXByb2R1Y2libGUgc3RhbGUtcmVhZGluZXNzIGNv
bmRpdGlvbiBpbiBwdWxzZS9wY21fcHVsc2UuYyBpcyBkb2N1bWVudGVkIGhlcmU6CgpodHRwczov
L2dpc3QuZ2l0aHViLmNvbS9haWJhcnovODllMzIxMjYyMjIyZTViYWJhNGE3YjY2ZGY1YTkyNWQK
CldoZW4gY2hlY2tfYWN0aXZlKCkgcmV0dXJucyB6ZXJvLCBwdWxzZV9wY21fcG9sbF9yZXZlbnRz
KCkgY2xlYXJzIHRoZSByZXBvcnRlZCBldmVudHMgYnV0IGNhbiBsZWF2ZSB0aGUgbm90aWZpY2F0
aW9uIHBpcGUgcmVhZGFibGUuIFRoZSBjYW5kaWRhdGUgZHJhaW5zIHN0YWxlIG5vdGlmaWNhdGlv
bnMgdXNpbmcgcHVsc2VfcG9sbF9kZWFjdGl2YXRlKCkgdW5kZXIgdGhlIGV4aXN0aW5nIG1haW5s
b29wIGxvY2suIFBvc2l0aXZlIHJlYWRpbmVzcyBhbmQgZXJyb3IgcGF0aHMgcmVtYWluIHVuY2hh
bmdlZC4KClRoZSBzYW1lIGNhbGxiYWNrIGJlaGF2aW9yIHdhcyBpbnNwZWN0ZWQgaW4gQUxTQSBt
YXN0ZXIuIENvbXBhcmF0aXZlIHRlc3RzIHdlcmUgcnVuIG9uIHRoZSBXYXlkcm9pZCBmb3JrIHVz
aW5nIHJlYWwgbmF0aXZlIExpbnV4IGxpYnJhcmllcyBhbmQgYW4gaXNvbGF0ZWQgUGlwZVdpcmUv
UHVsc2VBdWRpby1jb21wYXRpYmxlIHNlc3Npb24uIEFjcm9zcyAxMiwwMDAgZm9yY2VkIHN0YWxl
LXJlYWRpbmVzcyBjYXNlcyBwZXIgdmVyc2lvbiwgdGhlIG9yaWdpbmFsIHJldGFpbmVkIDEyLDAw
MCBmYWxzZSB3YWtldXBzLCB3aGVyZWFzIHRoZSBjYW5kaWRhdGUgcmV0YWluZWQgbm9uZTsgdmFs
aWQgcmVhZGluZXNzIHdhcyBwcmVzZXJ2ZWQgaW4gYWxsIDEyLDAwMCBjYXNlcy4gUGxheWJhY2sg
YW5kIGNhcHR1cmUgcmVncmVzc2lvbiB0ZXN0cyBhbHNvIHBhc3NlZC4KClRoZSBsaW5rZWQgR2lz
dCBjb250YWlucyB0aGUgYmlsaW5ndWFsIGV4cGxhbmF0aW9uLCBwYXRjaCwgbW9kaWZpZWQgc291
cmNlIGFuZCBvcmlnaW5hbCBsaWNlbnNlLiBUaGlzIGlzIGEgdGVzdGVkIGNhbmRpZGF0ZSBmb3Ig
YSBjb25kaXRpb25hbCBkZWZlY3QsIG5vdCB5ZXQgcHJvb2Ygb2YgdGhlIGNhdXNlIG9mIG5hdHVy
YWxseSBvY2N1cnJpbmcgQW5kcm9pZCBhdWRpbyBIQUwgaGFuZ3MuIEFMU0EgbWFzdGVyIGl0c2Vs
ZiBoYXMgbm90IHlldCBiZWVuIGJ1aWx0L3Rlc3RlZCBpbiB0aGlzIGludmVzdGlnYXRpb24uIEFu
ZHJvaWQgQUJJIGFuZCBsaXZlIHZhbGlkYXRpb24gcmVtYWluIHBlbmRpbmcuCgpDb3VsZCBtYWlu
dGFpbmVycyByZXZpZXcgdGhlIHN5bmNocm9uaXphdGlvbiBhbmQgc3VnZ2VzdCBhIHN1aXRhYmxl
IHVwc3RyZWFtIHJlZ3Jlc3Npb24gdGVzdD8KClJlbGF0ZWQgc3ltcHRvbSByZXBvcnQgKGNhdXNh
bCBjb25uZWN0aW9uIHVuY29uZmlybWVkKTogaHR0cHM6Ly9naXRodWIuY29tL3dheWRyb2lkL3dh
eWRyb2lkL2lzc3Vlcy8xNjgzCgpFc3Bhw7FvbDogc2UgaGEgcmVwcm9kdWNpZG8geSBjb3JyZWdp
ZG8gZW4gbGFib3JhdG9yaW8gdW5hIGNvbmRpY2lvbiBkZSBub3RpZmljYWNpb24gb2Jzb2xldGEu
IExhIGRvY3VtZW50YWNpb24gY29tcGxldGEgeSBsYXMgbGltaXRhY2lvbmVzIGVzdGFuIGVuIGVs
IEdpc3QgZW5sYXphZG8uCgpJc3N1ZSBVUkwgICAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2Et
cHJvamVjdC9hbHNhLXBsdWdpbnMvaXNzdWVzLzY5ClJlcG9zaXRvcnkgVVJMOiBodHRwczovL2dp
dGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtcGx1Z2lucwo=
