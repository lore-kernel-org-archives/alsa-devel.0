Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D5C606A33E
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=dpzeqG0R
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 195C2601E0;
	Tue,  8 Dec 2026 07:21:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 195C2601E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796710876;
	bh=YHIP0ffGjZ+8rX/AQaF5QDXhT8CLDrL4+hKoireS6aQ=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=dpzeqG0RiKLc+D+IBfaFXClYGVX8xhNliHrPveyASsNufA5gPIeyFMtMEjLaMyByW
	 vEi5m9J9tdFBHJuG08Z8EXxbI25MJbIrk+tGmPxIxHEISMLzmBQSZCy5x1X22K947r
	 E4zbzPJ+yX7hhCcXf1J+OStof7t6WGLGfX879Dvs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 059ABF805FF; Tue,  8 Dec 2026 07:20:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 79EC9F805C2;
	Tue,  8 Dec 2026 07:20:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C2774F80538; Tue,  8 Dec 2026 07:20:32 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796710820;
	b=UMPc++J24GIzFjA9LEOzZkeY5LNa8/jES4a/IEIJHw3OWWUat+sRxWwZrZPkLYBQNYi6
	 A9QFiV6HpmI5TdNCeJp3PNlTHQ8mYvp1TbNV6MOZczpLcO+6QXdaecUL7EkNQu34Fo+ES
	 1glYxJi3LWpcFkl6wOwpMNjnbJQtFF8qB/44VQlkuffZi2pXZkmEaeIVmv8KrO8kToQt8
	 EDraP5CFe3GsWO7GyaWy3GlM340sx+nJefGYTFrZ2qmiioikWO0ktn/13xuhEmIwbyD2X
	 sArhfb5JZLzAbElgis+9S0cVwCxHTchdAQfUn5zb5NEic1NQTD8kDfs2PhFkt6BNKaA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796710820;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=YHIP0ffGjZ+8rX/AQaF5QDXhT8CLDrL4+hKoireS6aQ=;
	b=r877U6IVLfgoj8PCYAjujcP68T6QoKBcJDRPbwsI7D14eqVfzkKgqfNwd52d9Q2j9XpS
	 nlfq5DOiKL6U8Mwb2i7D9Ew1+suh51NGN7RbngrqRQ5Rms0SbEyLEb1Xt6shuqC/TUbI3
	 JFlUFZT4+223o1fUMCq7yi931qOr+9kYzY2y2wr2TXCIXdgMv2/srb7rDtM7i0RqsmmI/
	 mfx5xuxDPzRtlyRi98UTl63bVJw7qjAvTawQWRU+WxEQBPBGzF8iXWyK7H1nDLcr+N+m4
	 d5ESxHlos380uWVh6kCwz2cIWHwbsXS8D2dBScTKKQSYyvqS8KsVHN6D+SUmrZBCIGA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 61EFCF8016D
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 07:20:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 61EFCF8016D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef32f806425a00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
Subject: USB-Audio: Creative: Add Sound Blaster Audigy Fx Pro profile
Date: Tue,  8 Dec 2026 07:20:32 +0100 (CET)
Message-ID-Hash: ZH3VEHT64ZR43EHX34CRTMPHBTBDH2I3
X-Message-ID-Hash: ZH3VEHT64ZR43EHX34CRTMPHBTBDH2I3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZH3VEHT64ZR43EHX34CRTMPHBTBDH2I3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #924 was edited from galpar:

Add a UCM2 profile for the Creative Sound Blaster Audigy Fx Pro (041e:32b7):

Outputs: Rear Speakers (HiFi 2.0 / 5.1 / 7.1 on hw:X,0), Rear Headphones (HiFi 2.0 on hw:X,0), Front Panel Headphones (hw:X,1), and Optical S/PDIF (hw:X,2).
Inputs: Rear Microphone & Rear Line Input (hw:X,1), Front Panel Microphone (hw:X,0).

Integrates with the kernel mixer controls (Rear Output Mode, Rear Input Mode, Rear Mic Boost Volume).

Related kernel patch: https://lore.kernel.org/all/20261207-audigy-fx-pro-quirk-v1-1-ecfea023d3ac@proton.me/

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/924
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/924.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
