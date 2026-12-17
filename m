Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B020606A32E
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=I5AAh0fF
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ED30F601F7;
	Thu, 17 Dec 2026 23:57:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ED30F601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797548246;
	bh=rIF3HqdZhaALhPO39LkoEc7vBNJby9bfItLWnClmZ68=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=I5AAh0fFg5ZGzEjxHmO0D8H6TWhe7bmfb4Ghuf2K9Okbaxyl82pRxSiI4cL3Y7Muq
	 h6iMTDZ70BsP8g+fQCG9hkFons82T9Z8WxMSGmA1m1Nbjv4QhGS7xwh5q6LGAuozdn
	 Smxse5ElXQ/q5LuNWtPqN0hTNNjBNS+VVYs545pQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CC17F8061A; Thu, 17 Dec 2026 23:56:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 97EA8F80616;
	Thu, 17 Dec 2026 23:56:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7813BF805A8; Thu, 17 Dec 2026 23:56:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797548206;
	b=oi2Cc5F8mqHMU5PvFYh6ZiuLb72SrHFwpCat7zVyAy6Y6JtJy67tNLz1qLWxf8QV3kdX
	 N25Xr6I7gNae7XqEaQMDFlSCF0ljC+Tjo2pieWHKLAGP8/MN5Ja6I2Qv5ESMGWBqHcNbv
	 Ru2Zy2EV8gWbl7kgnhQ6Cmg5ni0jU2B3Tof/DYrwwea0Ns8iBt9ZT2UkXUiNU+HZ4tLeJ
	 ED78249AhFfwcME3/OWnHlmQBGGNitOturXo42VskOVRQVI9CWrOFFhig72hByudWDskh
	 MSfO1MH+Pqghj5P2ApJ9MQZ6kw4oxO9fJQyiBcuuCLo2BXQp34rHpBXbiTLvelFdiWA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797548206;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=rIF3HqdZhaALhPO39LkoEc7vBNJby9bfItLWnClmZ68=;
	b=KhALkV0it8vJ5CpkGND+0TMb+Q6MA84kniWRMxAL8iGqTohOLh3j4u+e9lBqmHMH9Xm+
	 Cl6wggap3T5UxkRB/0pQ/MTqoZT3uIfljSyGhVNiirpPqxwwbmVyJl3jgvIgpaoRaHcO9
	 XXlxOFICIgnG9P9yHMqR90gO8mXDIv65BF27HfU5h8pjVX68a/vfoZ+6KDDozrDy8q7uk
	 mR4ByhmrNYBgG8pUg1VGYyNw/y04+jd8Nwxt927hLMmSG751leUqIKHVCXDwyHINmyl+B
	 0l9U35ucBr9q+VLT0/Se7K0GOR8Ox3HGVUuW79iLgr2YSU8jlebX6RDk7IySdHZnucw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 7363DF800B5
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:56:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7363DF800B5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22c91933bea00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/962@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/962@alsa-project.org>
Subject: ucm2: Intel: avs: hdaudio: match avs_hdaudio card driver name
Date: Thu, 17 Dec 2026 23:56:47 +0100 (CET)
Message-ID-Hash: 4LRN2B7WIBSCFR77MCM4LI7J3T6N75U7
X-Message-ID-Hash: 4LRN2B7WIBSCFR77MCM4LI7J3T6N75U7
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4LRN2B7WIBSCFR77MCM4LI7J3T6N75U7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #962 was opened from The-Bootloader:

Since kernel commit 65327c926e7c ("ASoC: Intel: avs: boards: Change hdaudio card name"), the AVS HDMI card reports driver name 'avs_hdaudio' and long name 'AVS HDMI' instead of 'hdaudioB0D2', so the existing configuration is no longer found and the HDMI outputs fall back to the ACP stereo-fallback profile with the IEC958 switch left off (no sound).

Add a long-name lookup for 'AVS HDMI' (the same driver also creates 'AVS HD-Audio' cards for analog codecs, which must not match).

Also, the HDMI PCM device numbers depend on the AVS topology: with current topologies they start at 0 ('HDMI/DP Jack', 'HDMI/DP,pcm=1 Jack', 'HDMI/DP,pcm=2 Jack'), so the fixed devices 1-3 skip the first output and point the others at the wrong IEC958 switch. Detect the numbering from the presence of the 'HDMI/DP Jack' control.

Tested on Google Teemo (Kaby Lake), kernel 7.0.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/962
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/962.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
