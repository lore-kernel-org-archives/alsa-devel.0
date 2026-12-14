Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3978606A31D
	for <alsa-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=oIsNsPc4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4C2D9601F0;
	Mon, 14 Dec 2026 22:18:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4C2D9601F0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797283092;
	bh=PFY/EMOM+gsq06l6C/9zGU3ZKWtDQf7/6Xrt4u6VtZ0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=oIsNsPc4RKmCPQq2rf4R1iKrwGjzWwPgQLmxCaZv1+AXrk83jzQoI1pQeZFyGbH8Z
	 Xy9+RLZeZizChit/DS6cMPE//47gwA4CMgZ0ZspwpHmsN4rrUvtqD8487QfhSBZXQt
	 s79bVjYxfPiwBfKeiYotzqpMdoSOz8Ky/HEkJoHY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15245F806BA; Mon, 14 Dec 2026 22:17:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7EFEAF806C6;
	Mon, 14 Dec 2026 22:17:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 88CC8F80580; Mon, 14 Dec 2026 22:17:32 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797283051;
	b=VRec3MxMRHWwTkIOlAzxUD4ljt0hBRyft8pZ0gyj0cOILkIz0CqBIQTJS/ArDeOjijn/
	 +1Dbb/vGKzt7fTQRkb/o+mzeZ1Gi7MyHgFJiSfMcbipCjWeO0nBfEj2UxKaI49zZ96qAa
	 adlb46Zit91ALa70QWbWhOSlZv58nBK1IPNFqNVXkD5f9AEhf3QHSrF4V2pMTjPRt8Mzw
	 3y16QwBbcDWdYrko5BvV091ypTcrzZZXjwKiuVDB6zj3i6djejVPfRtHcN8Hb0uYKGRso
	 wYcK3D41BTW8ZcBRSZVnrR5+tEy3sGA41aNwbZnifff57XGroYTBH6z2WmD0c4oKNgA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797283051;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=PFY/EMOM+gsq06l6C/9zGU3ZKWtDQf7/6Xrt4u6VtZ0=;
	b=lWDJtbx8mtKdoGDzoWHbO9IRJ6thPSjBLWD3IqLzHApVCKKP0YueR/MZltI3Keuoa7Mw
	 g54GgxBmEhMHtKfkPkx5a7pT4TfE8QVGatwLXVeRmiuImFN4LlwgV3kmf0gmrOe9PGSA3
	 3ADdh2WwyHeesObz2ElJ4ZkDTqmIaWskT40m8wezBXfV39Y4HqTkgD8ttm3OC8baAeYEb
	 F8I5zYJ4Xv1oiHuatLdzz3VZoJ9YIKoPuYjV+fMcO+SC3bsX2yT3AAnZrLDv7BvP2wlKY
	 m7OVDGR1Or1obvWuGc3DfEMKx4afRKEqr2scXcFhoFc4yb5uLj492uNSDDUEjp2KKzQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id BFBC1F80185
	for <alsa-devel@alsa-project.org>; Mon, 14 Dec 2026 22:17:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BFBC1F80185
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f13b69654fda00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/957@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/957@alsa-project.org>
Subject: USB-Audio: Roland: Add FANTOM-6/7/8 profile
Date: Mon, 14 Dec 2026 22:17:32 +0100 (CET)
Message-ID-Hash: CMLJKXYTP4GO66B77EH5XO27Y42M7GLX
X-Message-ID-Hash: CMLJKXYTP4GO66B77EH5XO27Y42M7GLX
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CMLJKXYTP4GO66B77EH5XO27Y42M7GLX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #957 was opened from PiotrGolonka:

Add UCM2 profile for the Roland FANTOM-6/7/8 workstation in VENDOR mode (USB ID 0582:0220).

The device exposes a 48 kHz FLOAT_LE USB audio interface with 6 output channels (3 stereo pairs: Main Out, Sub Out 1, Sub Out 2) and 32 input channels (16 stereo pairs: Input 1 through Input 16).

Provide both:
- HiFi: SplitPCM stereo outputs and inputs using Format FLOAT_LE
- Direct: Raw 6-channel playback / 32-channel capture at 48000 Hz

Tested on a Roland FANTOM-6/7/8 with ALSA UCM2 and live PCM streams.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/957
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/957.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
