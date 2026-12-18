Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F86606A32F
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DnU66PHj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7B2066018D;
	Fri, 18 Dec 2026 11:29:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7B2066018D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797589802;
	bh=40BucuErpntbDVTqw2+WODdD9rntEFPg2iBq44GFVZ4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=DnU66PHjlOjh+QD+HiLLGnrGO9XhzMYHLJlJ7I/xFjv4qMo9nawIvUL0sAmMGtN7c
	 mWKpxqU3ra9wd5SFq1Qoiyke1asrs8LB26Cz8sYpQePxSb6R1544nfh05aCFDfzeP9
	 i6UwpnY85e9k+rxITWhqSjSD4FAo2RqGuA7/uQaM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C52DBF8060D; Fri, 18 Dec 2026 11:29:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7FF89F80602;
	Fri, 18 Dec 2026 11:29:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D5B23F80538; Fri, 18 Dec 2026 11:29:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797589764;
	b=RabDLC6IeR3UBaLQHj8WqgT78p+yMbllM3IPNZiwFVf9oKhOwpNpmqLAZweHdJRTKUdF
	 liaqzyw1MmIb9AtZlfzgy+4eEmOXDAKlCaP0o8WcPxh1JYUJ+Iz1ZuA9j8SlVF50GRHMs
	 r1rTLV7ev5GYBl9YAzJZm3Gevq93XOkg013lTp7nLRRa+tblJqIGDC8n2YzFA6CqQFjHg
	 rEPv4fBBFzMLkL5X5xhniFuZOXJdmdC+7IPFrx7r9daLlakXXXTxD6jVNP1sQavjCF9Ya
	 0WO1CMzz6miLmfaHPVlv23H8FdKY5hoUQsUHkHZeNI4MNq2nUQ9mbFvFIb9+2RRxA2w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797589764;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=40BucuErpntbDVTqw2+WODdD9rntEFPg2iBq44GFVZ4=;
	b=JB8aupiVUKPtmp1qh6Dxfsmm5knaUXs5+Fgs+QaWz+v0LunrVh+ePs01fEs3XVfbE+5j
	 jm0G7VAR9JgZvYS0n0D4PD599zzRRZav9wuSunE85V5idPfSeqJEzHMxyMj0KkLnrEVBI
	 6G3dAwAX6ke8E9XemMO1f5nlzqIenbfYRiKmPcoPg80+zBuwWZUnZRZm9X1cCkM8rz5ht
	 1ywSo/6TlGKZ2hdJ5z/ltccxgMOEU2dsecS/agg1KG3sF6RSVdz73E8gIsWXb8cwPZXAi
	 CdAoVk2DM3ehXvzULDWuIvvTCRR79TOAGKsST8lh6PRzkxpW3Aa+ioTT5nMZl17Yorg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 104D7F80518
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 11:29:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 104D7F80518
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f2525d6fedfe00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/964@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/964@alsa-project.org>
Subject: ucm2: Qualcomm/sm8250: add Xiaomi Mi Pad 5 Pro HiFi configuration
Date: Fri, 18 Dec 2026 11:29:24 +0100 (CET)
Message-ID-Hash: S6DPDJGWUQD6YQZ6FLIBKWZZD5VM4LNX
X-Message-ID-Hash: S6DPDJGWUQD6YQZ6FLIBKWZZD5VM4LNX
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/S6DPDJGWUQD6YQZ6FLIBKWZZD5VM4LNX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NjQgd2FzIG9wZW5lZCBm
cm9tIE1hZ21hLTcxNDUzOgoKQWRkIGEgVUNNMiBIaUZpIGNvbmZpZ3VyYXRpb24gZm9yIHRoZSBY
aWFvbWkgTWkgUGFkIDUgUHJvIChgeGlhb21pLGVsaXNoYCwgUXVhbGNvbW0gU004MjUwKS4KCiMj
IyBIYXJkd2FyZSAmIFJvdXRpbmcKLSAqKkNhcmQgZHJpdmVyOioqIGBzbTgyNTBgCi0gKipDYXJk
IG5hbWVzOioqIGBYaWFvbWkgTWkgUGFkIDUgUHJvYCAoRFQgbW9kZWwpIC8gYHhpYW9taS1NaVBh
ZDVQcm9gIChTTUJJT1MvRE1JIHVuZGVyIEVGSS9VLUJvb3QpIOKAlCBib3RoIGB1Y20yL2NvbmYu
ZC9zbTgyNTAvYCBzeW1saW5rcyBhcmUgaW5jbHVkZWQgc28gdGhlIHByb2ZpbGUgbWF0Y2hlcyBi
b3RoIG5vbi1ETUkgYW5kIEVGSS9VLUJvb3QgYm9vdHMgd2l0aG91dCBhZmZlY3Rpbmcgb3RoZXIg
U004MjUwIGJvYXJkcy4KLSAqKlNwZWFrZXJzOioqIEVpZ2h0IENTMzVMNDEgYW1wbGlmaWVycyBv
biBgVEVSVElBUllfVERNX1JYXzBgIChgTXVsdGlNZWRpYTFgKSB3aXRoIGNvbnNlcnZhdGl2ZSBz
cGVha2VyIHByb3RlY3Rpb24gbGV2ZWxzIChgRGlnaXRhbCBQQ00gVm9sdW1lIDg2NWAsIGBBbmFs
b2cgUENNIFZvbHVtZSAyMGAsIGBEU1AxIFByZWxvYWQgU3dpdGNoIDFgLCBgRFJFIFN3aXRjaCAx
YCwgc29mdCByYW1wIGA0bXNgLCBhbmQgYFBDTSBTb3VyY2UgRFNQYCByb3V0aW5nKS4KLSAqKk1p
Y3JvcGhvbmU6KiogQnVpbHQtaW4gV0NEOTM4eCBTb3VuZFdpcmUgYW5hbG9nIG1pY3JvcGhvbmUg
b24gYFRYX0NPREVDX0RNQV9UWF8zYCB1c2luZyBhIGRlZGljYXRlZCBgTXVsdGlNZWRpYTJgIGZy
b250LWVuZCwgd2l0aCBleHBsaWNpdCBgQURDMWAvYEFEQzRgIHBvd2VyIHN3aXRjaGVzIGFuZCBj
YXB0dXJlIG1peGVyIHJvdXRlIGNvbmZpZ3VyZWQgaW4gYFNlY3Rpb25WZXJiYCBzbyB0aGUgY2Fw
dHVyZSBQQ00gb3BlbnMgY2xlYW5seSBkdXJpbmcgcHJvZmlsZSBwcm9iaW5nLgoKIyMjIFZhbGlk
YXRpb24gJiBIYXJkd2FyZSBJbmZvCi0gVmFsaWRhdGVkIHdpdGggYGFsc2EtdGVzdHMvcHl0aG9u
L3VjbS12YWxpZGF0b3IyYCAoYHVjbS5weSBjb25maWdzIC0tbGV2ZWw9MGAgYW5kIGAtLWxldmVs
PTJgKTogMCB3YXJuaW5ncy9lcnJvcnMuCi0gVGVzdGVkIG9uIFhpYW9taSBNaSBQYWQgNSBQcm8g
KFNNODI1MCwgQ1NPVCBwYW5lbCkgd2l0aCBQaXBlV2lyZS9XaXJlUGx1bWJlcjogc3RlcmVvIHBs
YXliYWNrIGFjcm9zcyBhbGwgZWlnaHQgYW1wbGlmaWVycyBhbmQgc2ltdWx0YW5lb3VzIGJ1aWx0
LWluIG1pY3JvcGhvbmUgY2FwdHVyZS4KLSBgYWxzYS1pbmZvLnNoIC0tbm8tdXBsb2FkYCBvdXRw
dXQgZnJvbSB0aGUgZGV2aWNlOiBodHRwczovL2dpc3QuZ2l0aHViLmNvbS9NYWdtYS03MTQ1My80
MTY1ZWZlYTk0OGRhYzkwOTZjMGE5MTZjNTIxNTExZgoKUmVxdWVzdCBVUkwgICA6IGh0dHBzOi8v
Z2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZi9wdWxsLzk2NApQYXRjaCBVUkwg
ICAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mL3B1bGwv
OTY0LnBhdGNoClJlcG9zaXRvcnkgVVJMOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0
L2Fsc2EtdWNtLWNvbmYK
