Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C75F606A31F
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=N9ekWymW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D58B460205;
	Thu, 31 Dec 2026 01:49:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D58B460205
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798678166;
	bh=5GMaCRU7aw2yTl5Yh5P+AeeOIkHQEt//svEZJ8awO/s=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=N9ekWymW0V2C7SKtuXfZLaszv9tKYeKPK3PjHTNsBoOUEyxuLqCCzAM/lyqL+gxnk
	 +5apvan7KeC5nnrRjm7/MSsdxMv+FHsu9ioN0GfI0CPj9CvqDpyzK5BDnuJni1A5ZS
	 qZ1UwRyUh1XnHNsL4q6f/kW5lSMef7oNimFgpMEU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73F5BF80606; Thu, 31 Dec 2026 01:48:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 23100F805F4;
	Thu, 31 Dec 2026 01:48:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 70D97F8053D; Thu, 31 Dec 2026 01:48:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798678127;
	b=HDWoerkFwYzROP9nFdOb74Va2tJWw6WqTZRbWY3hIrbdzkwdLPrnjHetczRdcbrtLKeJ
	 tTi/7geNpG3OSAWHnnK0E14gj7rBJUY0Ga8YJyrIgh9evdhUtw3T+jMDsJUc5rhigw/XL
	 Ci4F1bkApr616tdQE87rOXQuWS06d3o9n3aoF7Tfyu3tjkQk3fKI5tsgegPYZILpFJMfS
	 2j7faAVmOnNQ0liInHvX2xMBBmkNnQsUFAclumi/XBi51Z43MWw5pFrzSkhfoSjOOahfo
	 Cn8QtbjIWVy82to5D+f4LhWHhNjfF+ykY2/zw+eXhFXGcdcIz1iGJnNx8p5K9cNmfbg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798678127;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=5GMaCRU7aw2yTl5Yh5P+AeeOIkHQEt//svEZJ8awO/s=;
	b=ICEBS3IsTO4nM4aR6QSu7gyBDUlPYNXv/HEVraCn87duhiDNMPYJpftzVPbqb337bKaV
	 Aavo2m5olRXQN2byACctCJd9+Y39lpXzczX7Ny9CD7i7XgVblsG7BTsUU2vsHWyOry4/j
	 MgoAR7FoUL1C9hjagZeFiu818XPiH2sFR1Y5DwlxZOq6Y+QskjrJKnUeI4mf03URmdQer
	 TryLx6tumAFDW3jOgT1F04WgeTH3IaSYA1z2EGG9ayirqNFRqfKzQdazT+mC2OEH/ZzWr
	 kn0+m08sdotuYYr2lzU7XuUvsZMvW2mw1lYWTsJ1UofDsS4cfvsgeJD1Qe61V0HG+Cw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 314FFF8007E
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 01:48:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 314FFF8007E
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f63039bb074100-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
Subject: USB-Audio: Add ASUS ROG Strix X670E-I Gaming WiFi (ROG Strix Hive)
 profile
Date: Thu, 31 Dec 2026 01:48:51 +0100 (CET)
Message-ID-Hash: GSJGO4B6DXS6PIKWOSVST7GZU66YWS63
X-Message-ID-Hash: GSJGO4B6DXS6PIKWOSVST7GZU66YWS63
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GSJGO4B6DXS6PIKWOSVST7GZU66YWS63/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #986 was opened from Johnex:

The ASUS ROG Strix X670E-I Gaming WiFi uses the external USB-connected **ROG Strix Hive** DAC/amp (`0b05:1a7a`) instead of an onboard Realtek ALC4080 codec.

Previously, `0b05:1a7a` was matched by `Realtek/ALC4080`, which:
- Mapped the microphone input to `hw:${CardId},2` (non-existent on this device; capture is on `hw:${CardId},1`).
- Left `'Mic Capture Switch'` muted (`off`) by default.
- Relied on `'Headphone - Output Jack'` and `'Mic - Input Jack'` controls that remain `off` on this hardware, preventing PipeWire/PulseAudio from exposing the `HiFi` profile.

This patch moves `0b05:1a7a` out of `Realtek/ALC4080` and adds a dedicated `Asus/ROG-Strix-X670E-I-Hive` profile that maps playback to `hw:${CardId},0`, maps capture to `hw:${CardId},1`, enables `'Mic Capture Switch'`, and omits the non-functional jack-sense controls. Verified with `ucm.py` and tested on hardware.

**Hardware dump (`alsa-info.sh`):** [alsa-info-rog-strix-x670e-i-hive.txt](https://github.com/user-attachments/files/37033411/alsa-info-rog-strix-x670e-i-hive.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/986
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/986.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
