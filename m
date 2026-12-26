Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F72606A31A
	for <alsa-devel@archiver.kernel.org>; Sat, 26 Dec 2026 00:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SRAKDMba
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BB9F460201;
	Sat, 26 Dec 2026 01:47:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BB9F460201
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798246082;
	bh=PxsoRUcPht1QdEYBJkoMOXpm6rRCM2Z73CTph0EtmIs=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=SRAKDMbaPc4syQIlaH3JyB92NfS2ncMGSN6A+KFwkGH5tNVpXodtZwsGaKwipN0uz
	 VwcCK0Ghhw5BnFkolLhj4Pm3jxxFEtpKrEHBzW4biGlTsPrcQnz9JGREV9ri86JThi
	 FpzWtujSXuR23r8i5tgi57zjPN4FG5LVX4aGUjaA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3344DF80602; Sat, 26 Dec 2026 01:47:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EEE7BF805FD;
	Sat, 26 Dec 2026 01:47:26 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4BBEDF805C7; Sat, 26 Dec 2026 01:47:21 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798246040;
	b=ZMd878K6Mi5EDE+Z6IkFdY59NHWSBvC6n++fYGZ7W3w5fVwyhVaqIN2mt0BaKI8IDvew
	 3aBKF705IQS9cq5QdMFh87c5PGobqmki81Fe0rb479T1cZF3e1j+oIYMYRLuPLrqRpFnW
	 WZO9HCA2Gc/5S/IMdqZq9NH5dE9EYVTnjzUy4fL0xRWwtbZIv1VtFDEOQoz+8VNadJ3ZI
	 3yFyEK5H7lfwlBCB/dIAvb6KgQf8FxfgXPk1bz6v1Twm5x+kr/P2LrOLVv1or1AxNffy3
	 mGXh2j6jtFP/aOQQKiH3BVCrDj6kzQyeL9txk6EwJcHusRtVH5XqIrQaa0nk9Gp5IlA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798246040;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=PxsoRUcPht1QdEYBJkoMOXpm6rRCM2Z73CTph0EtmIs=;
	b=FgH6Yh3FggFxlpuKvzFl4rj9M6CPJRAjPiANerQJCwkY5ENHDn79+R5opXipF/SOmnuD
	 rli5LU/sN6e0rMbDz/29fpW4T8QpSh/crV5uBzqmOrRmtEihC+ms6odRQdo5FodPaBvIt
	 qNGHneR3ATetfM2p9hmEVHk+4rAD6HAKR6V+D4m9lZGI8mv7fIEMZEbkA+kL/EFyG6r9x
	 xDX5QZeHdtmnvyGB48fnjoqmId79XstN0BZnmDZStaFgwc2DIFRvTG3HOxh1Kk5EaJniy
	 yVB+5w1iRnciQayiZy/9mI+83WkWCUtQyLFOMJlbgMn3JDfYvo1Fd6eubOV5AwLtBGw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 582C4F80020
	for <alsa-devel@alsa-project.org>; Sat, 26 Dec 2026 01:47:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 582C4F80020
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f4a73e93bdda00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/975@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/975@alsa-project.org>
Subject: ucm2: Intel: sof-hda-dsp: Fix Acer Predator PH18-73 analog playback
Date: Sat, 26 Dec 2026 01:47:21 +0100 (CET)
Message-ID-Hash: LSGI22BKOBASNSWJUXXUXDIIDXE5FZWB
X-Message-ID-Hash: LSGI22BKOBASNSWJUXXUXDIIDXE5FZWB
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LSGI22BKOBASNSWJUXXUXDIIDXE5FZWB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NzUgd2FzIG9wZW5lZCBm
cm9tIFphY3JhaW46CgojIyBTdW1tYXJ5CgpBZGQgYSBkZXZpY2Utc3BlY2lmaWMgQUxTQSBVQ00g
Y29uZmlndXJhdGlvbiBmb3IgdGhlIEFjZXIgUHJlZGF0b3IgUEgxOC03MyAoQWNlciBIZWxpb3Mg
WlBEKS4KCiMjIyBIYXJkd2FyZQoKLSBDb2RlYzogUmVhbHRlayBBTEMyNDUKLSBTdWJzeXN0ZW0g
SUQ6IGAxMDI1OjE4MmNgCi0gRHJpdmVyOiBgc29mLWhkYS1kc3BgCi0gQW1wbGlmaWVyczogMiDD
lyBDaXJydXMgTG9naWMgQ1MzNUw0MQoKIyMjIENoYW5nZXMKCi0gRXhwb3NlIHRoZSBpbnRlcm5h
bCBzcGVha2VycyBhcyBhIHByb3BlciBTcGVha2VyIGRldmljZSByYXRoZXIgdGhhbiBhIHNlY29u
ZCBsaW5lIG91dHB1dC4KLSBVc2UgdGhlIFBvc3QgTWl4ZXIgQW5hbG9nIHBsYXliYWNrIHZvbHVt
ZSBmb3IgaGVhZHBob25lcyBhbmQgc3BlYWtlcnMuCi0gQ29uZmlndXJlIHRoZSByZXNwZWN0aXZl
IHBsYXliYWNrIHN3aXRjaGVzIGFuZCBtdXR1YWwgZGV2aWNlIGV4Y2x1c2lvbi4KLSBJbml0aWFs
aXplIHRoZSBtaXhlciBhdCBhIGNvbnNlcnZhdGl2ZSBvdXRwdXQgbGV2ZWwuCi0gUHJlc2VydmUg
bWljcm9waG9uZSwgSERNSSBhbmQgZXhpc3RpbmcgU09GIHByb2Nlc3NpbmcgY29uZmlndXJhdGlv
bnMuCi0gUmVzdHJpY3QgdGhlIGNvbmZpZ3VyYXRpb24gdG8gbWF0Y2hpbmcgaGFyZHdhcmUuCgoj
IyMgVGVzdGluZwoKVGVzdGVkIG9uIHBoeXNpY2FsIGhhcmR3YXJlIHJ1bm5pbmcgYSBsb2NhbGx5
IHBhdGNoZWQgQ2FjaHlPUyBrZXJuZWwgKGA3LjQuMC0zLWNhY2h5b3NgKS4KCkluaXRpYWwgaGFy
ZHdhcmUgdGVzdGluZyB3YXMgcGVyZm9ybWVkIHVzaW5nIGBhbHNhLXVjbS1jb25mIHYxLjIuMTYu
MWAgd2l0aCB0aGUgcmVsZXZhbnQgZXhpc3RpbmcgdXBzdHJlYW0gU09GIGNvbmRpdGlvbiBmaXhl
cyBiYWNrcG9ydGVkLgoKVGhlIGZpbmFsIHBhdGNoIHdhcyBzdWJzZXF1ZW50bHkgdGVzdGVkIGFn
YWluc3Q6CgotIGFsc2EtdWNtLWNvbmY6IGAyMDEyODlhYAotIGFsc2EtbGliOiBgOGI1ZjZjMWAK
LSBQaXBlV2lyZTogYDEuNi4xMmAKLSBXaXJlUGx1bWJlcjogYDAuNS4yMWAKClZlcmlmaWVkIGhl
YWRwaG9uZSBhbmQgc3BlYWtlciBwbGF5YmFjaywgaW5kZXBlbmRlbnQgdm9sdW1lIGNvbnRyb2ws
IG11dGUsIGF1dG9tYXRpYyBqYWNrIHN3aXRjaGluZywgbWljcm9waG9uZSBjYXB0dXJlIGFuZCBj
b21wYXRpYmlsaXR5IHdpdGggYSB2aXJ0dWFsIHN1cnJvdW5kIGNvbmZpZ3VyYXRpb24uCgpUaGUg
bWl4ZXIgaW5pdGlhbGl6YXRpb24gc2VxdWVuY2Ugd2FzIGFsc28gZXhwbGljaXRseSB0ZXN0ZWQg
dXNpbmcgdGhlIGNvbXBhdGliaWxpdHkgd29ya3RyZWUuCgojIyMgS25vd24gbGltaXRhdGlvbnMK
CkhETUkgZGV2aWNlIGRlZmluaXRpb25zIHdlcmUgc3VjY2Vzc2Z1bGx5IHBhcnNlZCwgYnV0IHBo
eXNpY2FsIEhETUkgcGxheWJhY2sgd2FzIG5vdCB0ZXN0ZWQuCgpEdXJpbmcgaGFyZHdhcmUgdGVz
dGluZywgaW50ZXJtaXR0ZW50IENTMzVMNDEgYW1wbGlmaWVyIHBvd2VyLXVwIHRpbWVvdXRzIChg
Q1MzNUw0MV9QVVBfRE9ORV9NQVNLYCwgZXJyb3IgLTExMCkgd2VyZSBvYnNlcnZlZC4gVGhlc2Ug
d2VyZSBhbHJlYWR5IHByZXNlbnQgd2l0aCB0aGUgcHJldmlvdXMgVUNNIGNvbmZpZ3VyYXRpb24u
CgpXaGlsZSBpbnRlcm5hbCBzcGVha2VyIHBsYXliYWNrIGFuZCB2b2x1bWUgY29udHJvbCB3b3Jr
LCBjb3JyZWN0IG9wZXJhdGlvbiBvZiB0aGUgaW5kaXZpZHVhbCB3b29mZXJzIGhhcyBub3QgYmVl
biBpbmRlcGVuZGVudGx5IHZlcmlmaWVkLgoKVGhpcyBwYXRjaCBhZGRyZXNzZXMgVUNNIGRldmlj
ZSByb3V0aW5nLCBtaXhlciBpbml0aWFsaXphdGlvbiBhbmQgdm9sdW1lIGNvbnRyb2wuIEl0IGRv
ZXMgbm90IGF0dGVtcHQgdG8gcmVzb2x2ZSB0aGUgZXhpc3RpbmcgYW1wbGlmaWVyIGlzc3Vlcy4K
CiMjIyBSZWxhdGVkIGtlcm5lbCBwYXRjaAoKVGhlIGhlYWRzZXQgbWljcm9waG9uZSBmaXggaGFz
IGJlZW4gc3VibWl0dGVkIHNlcGFyYXRlbHkgdG8gdGhlIExpbnV4IHNvdW5kIHN1YnN5c3RlbToK
Cmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMjUtYWNlci1waDE4LWhlYWRzZXQtbWlj
LXYxLTEtZWU2NjQzNGM0NWY2QHByb3Rvbi5tZS8KCiMjIyBIYXJkd2FyZSBpbmZvcm1hdGlvbgoK
VGhlIGF0dGFjaGVkIEFMU0EgaW5mb3JtYXRpb24gcmVwb3J0IGhhcyBiZWVuIHNhbml0aXplZCB0
byByZW1vdmUgdW5yZWxhdGVkIG5ldHdvcmsgaWRlbnRpZmllcnMgYW5kIHByb2Nlc3MgYXVkaXQg
aW5mb3JtYXRpb24uCgojIyMgRGV2ZWxvcG1lbnQgdHJhbnNwYXJlbmN5CgpUaGlzIGNoYW5nZSB3
YXMgY29sbGFib3JhdGl2ZWx5IGRldmVsb3BlZCB3aXRoIENoYXRHUFQgYXNzaXN0YW5jZS4gSSBj
b250cmlidXRlZCB0byBkaWFnbm9zaXMsIGltcGxlbWVudGF0aW9uLCByZXZpZXcgYW5kIGhhcmR3
YXJlIHRlc3RpbmcuCgpbYWxzYS1pbmZvLXByLnR4dF0oaHR0cHM6Ly9naXRodWIuY29tL3VzZXIt
YXR0YWNobWVudHMvZmlsZXMvMzY4NTM1NzEvYWxzYS1pbmZvLXByLnR4dCkKClJlcXVlc3QgVVJM
ICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85
NzUKUGF0Y2ggVVJMICAgICA6IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11
Y20tY29uZi9wdWxsLzk3NS5wYXRjaApSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRodWIuY29t
L2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mCg==
