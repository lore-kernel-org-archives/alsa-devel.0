Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C42C606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mNONuKJY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EB2B460200;
	Wed, 16 Dec 2026 07:38:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EB2B460200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797403140;
	bh=KG61DT7Zi6e3Jcoyji1Snf+0X2sSSRJdlXJgz2eoQAU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=mNONuKJYSXOvruiyRZhdohjkAPdiSjpR36+WLHkGxRd2T6cBtuv69f64W9is+UOw4
	 /ejxs/wXM2jhGiya44bcMamt8h40iaRgiW8Anb7sgahRCLKP2cLgiVnUSALYND4WFU
	 SYpx+yLpudtGtfYV0wHUrlNNT8zfxEmvJUtFzDC0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8DA5BF806BF; Wed, 16 Dec 2026 07:38:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A70A8F806BE;
	Wed, 16 Dec 2026 07:38:25 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 04449F804B2; Wed, 16 Dec 2026 07:38:19 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797403098;
	b=Rl/JE7SyxtDFx8mrFcwuSBInDH/hmMCn1mDr2qTqEin15kvGSrXLwkTAPcMvKsnCsi1G
	 BlyREWQAnXGHBkw+nHR05q9d/JBYQ8HGukczfHSBX26BzPBVQfTZlzrU+TKkskUN9tN61
	 WG+E+vktRBovQWm54Kog279TgbA22VElVWZ4oIEuOsGvf4j9DpeZ7413JDM3I+VPrs1wk
	 +wplZARIsxoYG+FCPMIiwBQT1i4vT6J+mYbW2cqEg+6F9QpK+xi8H0cneGAJBk/bdivpk
	 8AkkrR6aJqfXL8IW5qFc44eIbUO32lhtZMdLcJwVsLLF+eKuAop7k7ORYuVNAvZcEEg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797403098;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=KG61DT7Zi6e3Jcoyji1Snf+0X2sSSRJdlXJgz2eoQAU=;
	b=J/ic7ORh1Dh6l4WvN2uNlLO5UNJ//glrP2l+0OOXz1TSMMdJdP1Vdf/5iM/q67DhRM7j
	 FrbfE0SE0V9PC8TGTNpOqGAv/rUM0Tu0jJi/4PAuxpnK88PHo5qJ4B5kp1r+azxHPUtZh
	 dK2oRK4EM1jrbRTsz0a02KB5p2hi+szbl5rhzQ1UgtxiX/sjbDzMJOD2xdHM78+a0yjk4
	 BjFciyDa2+dYAyx99G3tl/qsgDK/4+j+NMMnidezgP/IEUDPnMZ7Hu3W0EViDrAgHhW9B
	 SoBhyGVa4CZH4kSR0FdeH34PHtF22FVGUFHHSAMBvOA+RjB8rSw9wiioBcOHoaPplvA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 63804F8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 07:38:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 63804F8001F
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f1a897f9e15900-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/959@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/959@alsa-project.org>
Subject: ucm2: add SpacemiT K3 DeepComputing FML13V05 profile
Date: Wed, 16 Dec 2026 07:38:19 +0100 (CET)
Message-ID-Hash: DCJ234YTAAK54XZSASZ2MDTE3TXXHKO6
X-Message-ID-Hash: DCJ234YTAAK54XZSASZ2MDTE3TXXHKO6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DCJ234YTAAK54XZSASZ2MDTE3TXXHKO6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NTkgd2FzIG9wZW5lZCBm
cm9tIExvd2VSQU06CgpBZGQgYSBVQ00yIHByb2ZpbGUgZm9yIHRoZSBEZWVwQ29tcHV0aW5nIEZN
TDEzVjA1IGxhcHRvcCAoU3BhY2VtaVQgSzMgU29DLCBFUzgzMjYgY29kZWMgdmlhIGBzaW1wbGUt
YXVkaW8tY2FyZGAgb24gYGQ0MDI2ODAwLmkyc2AsIGRyaXZlciBgc25kX3NvY19zaW1wbGVfY2Fy
ZGAsIGNhcmQgbG9uZ25hbWUgYFNwYWNlbWlULWszX2RlZXBjb21wdXRpbmdfZm1sMTN2MDUtTm90
U3BlY2lmaWVkYCkuCgpUaGUgYGNvbmYuZC9zaW1wbGUtY2FyZC9gIGVudHJ5IGZvbGxvd3MgdGhl
IGV4aXN0aW5nIGxvbmduYW1lLWJhc2VkIGNvbnZlbnRpb24gKGFzIHVzZWQgYnkgdGhlIExpYnJl
bSA1IGVudHJpZXMpLiBOb3RlIHRoZSBgLU5vdFNwZWNpZmllZGAgc3VmZml4IGluIHRoZSBsb25n
bmFtZSBjb21lcyBmcm9tIHRoZSBzaW1wbGUtY2FyZCBsb25nbmFtZSBjb25zdHJ1Y3Rpb24gb24g
dGhlIGtlcm5lbCBzaWRlOyBtYXRjaGluZyBvbiB0aGUgZnVsbCBsb25nbmFtZSBpcyByZXF1aXJl
ZCBoZXJlIGJlY2F1c2UgdGhlIGRyaXZlciBuYW1lIChgc2ltcGxlLWNhcmRgKSBpcyBnZW5lcmlj
LgoKKipQcm9maWxlIGNvbnRlbnRzOioqCgotIERldmljZXM6ICoqU3BlYWtlcioqIChTcGVha2Vy
IFN3aXRjaCArIFNQS0wvU1BLUiB2b2x1bWVzKSwgKipIZWFkcGhvbmVzKiogKGJvdW5kIHRvIHRo
ZSBrZXJuZWwgYEhlYWRwaG9uZSBKYWNrYCBjb250cm9sIGZyb20gZXM4MzI2IGphY2sgZGV0ZWN0
aW9uKSwgKipNaWMqKiAoaW50ZXJuYWwgbWljcm9waG9uZSkuCi0gYEJvb3RTZXF1ZW5jZWAgc2V0
cyBgSFBWb2wgU1BLVm9sIFN3aXRjaGAgdG8gYEhQVk9MOiBIUEwrSFBSLCBTUEtWT0w6IFNQS0wr
U1BLUmAg4oCUIHRoZSByZXNldCBkZWZhdWx0IChgSFBWT0w6IEhQTCtIUEwsIFNQS1ZPTDogSFBM
K0hQTGApIHJvdXRlcyB0aGUgbGVmdCBjaGFubmVsIGludG8gYm90aCBzcGVha2VyIGNoYW5uZWxz
LgotIEludGVybmFsIG1pYzogYEFEQyBQR0EgVm9sdW1lYCB0byArMjQgZEI7IHRoZSBkcml2ZXIg
ZGVmYXVsdCBvZiAwIGRCIHJlbmRlcnMgY2FwdHVyZSB1bnVzYWJseSBxdWlldCAo4oiSNTQgZEJG
UyBwZWFrIGluIGFuIGFtYmllbnQgcm9vbSkuCi0gQWxsIERBQyBwYXRoIHZvbHVtZXMgKGBIUEwv
SFBSYCwgYFNQS0wvU1BLUmAgYFBsYXliYWNrIFZvbHVtZWAsIDDigJMxOTEgaW4gMC41IGRCIHN0
ZXBzKSBzZXQgdG8gMTkxID0gMCBkQi4KCioqVmVyaWZpZWQgb24gaGFyZHdhcmU6KiogV2lyZVBs
dW1iZXIgYXBwbGllcyB0aGUgcHJvZmlsZSAoc2lua3Mvc291cmNlcyBuYW1lZCAiSW50ZXJuYWwg
U3BlYWtlcnMiLyJJbnRlcm5hbCBNaWNyb3Bob25lIiwgSGVhZHBob25lcyByb3V0ZSBhdmFpbGFi
aWxpdHkgZm9sbG93cyB0aGUgamFjayBzdGF0ZSksIGBhbHNhdWNtYCBsaXN0cyBhbGwgdGhyZWUg
ZGV2aWNlcywgYW5kIEFMU0EgY2FwdHVyZSBwcm9kdWNlcyBzYW5lIGxldmVscyBhdCArMjQgZEIu
CgpSZXF1ZXN0IFVSTCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVj
bS1jb25mL3B1bGwvOTU5ClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1w
cm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NTkucGF0Y2gKUmVwb3NpdG9yeSBVUkw6IGh0dHBz
Oi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
