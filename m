Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E55606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 25 Dec 2026 11:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=gS4sfjzB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 050D0601C7;
	Fri, 25 Dec 2026 12:24:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 050D0601C7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798197880;
	bh=ck4cczryPnYJmCW/WRm4nO9hQTSMdJ0hZ9gvKtZvk2g=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=gS4sfjzBB9C2XPP8gNqS88r1He4/UMr5UInbhuuXEhWLNizWSyeIvOPdnF8rJ3xpT
	 83FV4DMqiSDKdsqTiDkElT/KwwTIfJ3NlncXPtueEH1B7f0rI5Aq/VGZloC52h1ONW
	 lpLX4D4m///qHewIhszLM7LDxFQnfUO3Qjyp1ubU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2EC7BF805F9; Fri, 25 Dec 2026 12:24:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D92B3F805FC;
	Fri, 25 Dec 2026 12:24:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7D309F80568; Fri, 25 Dec 2026 12:24:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798197842;
	b=Uig6kyI/VZvd0FEQnpiYmzsGIWdpI7xC44CbzD/JFhJ7+nANRVDfyTp2Uk1CbAC2YqfZ
	 BFVh+9gBFTLF/B0ZvP2LHbuz+YdfLvKfb8BdXhJ0WggmaLax7iGNVjEY9inqRD+I92NKo
	 k6LCOUj5KZsAGo/9+cokHy6ABsBhEsmyMMmgIp00S83iMT5R5VQHQhMQ8knIPyknfHLXG
	 ERQ+0SbSbmnnk+FmAvRSa08vlxMRisyCQ+EeaqnsQ42HhMa3zJsvdP28foUHtaTb3wL0o
	 Zu7o4NPxI0n8G0/pANMHTEGzrfa/hAL3C3bIFwMo17L87xh5/pHnDI86p0L9Vu/NreQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798197842;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=ck4cczryPnYJmCW/WRm4nO9hQTSMdJ0hZ9gvKtZvk2g=;
	b=PpJwOf7MP9wabo3sTEPa5Ra4cjnCzBMD1o2NWqRUbeoViqp75JeY89xyPqnYkElCa4Ru
	 6CBIkCj4lLZ9xDqTCd1O4w/NoFh0HnqLqQ7yugBsIgNSFxqmVJWyM3MAsUghWdEOJ8pHw
	 3fU2laPQ1Gvbq0Y4gIHw4shdSnzmNTr+tGB4KvxC2dF8xkI5nCL9BCpugrBKLGagCZ3/7
	 Rl6tjfHuriA/alKr6vMPTV9gIdfTkvGnjJPhOyTVGt73i6/84KZjUI3AYLQ0JnS3wS2Ek
	 Tbq5GJmMZ7gEHcFzd8KyHxZZGU+bRuaVHafSO6o1b99RocmWJAd6zBl+3OU5t5aysVQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id EF15FF800D2
	for <alsa-devel@alsa-project.org>; Fri, 25 Dec 2026 12:24:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EF15FF800D2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f47b68b591cd00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/974@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/974@alsa-project.org>
Subject: ucm2: Qualcomm: sm8550: Add Samsung Galaxy Tab S9
Date: Fri, 25 Dec 2026 12:24:02 +0100 (CET)
Message-ID-Hash: CVCP2VLEAJ3DY4JBQN6FPRKISFAWBF6F
X-Message-ID-Hash: CVCP2VLEAJ3DY4JBQN6FPRKISFAWBF6F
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CVCP2VLEAJ3DY4JBQN6FPRKISFAWBF6F/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #974 was edited from nacht-de:

[pipewire-alsa-info.txt](https://github.com/user-attachments/files/36840939/pipewire-alsa-info.txt)
Tested on the tablet with PipeWire 1.6.12. The alsa-info output is attached.

The topology is in linux-msm/audioreach-topology#100. The device tree patches for the microphones are still under review on the mailing list.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/974
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/974.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
