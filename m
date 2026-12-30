Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46566606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ljxgGylm
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B2BE26025A;
	Wed, 30 Dec 2026 17:46:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B2BE26025A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798649197;
	bh=KqNdkGFY/3iFS59SHhye8K/1Pjyc/sfp1WVpIKh0iFg=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=ljxgGylmeuEm4L+gQ29C2pamn0w3jbVZ9pYn03MB9FQ5D2nqIJpqzwC4kz4hqxFA7
	 NjEoWTBhnSE8suPZdZu6B6BM+M+L8rrj6TlPYdnreryZ37/s/m+4xBu1wl74OaANGj
	 aO/27bqCApCQSNwGejO4YF+wuJTuYjD8j5QA/duw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 530F5F80609; Wed, 30 Dec 2026 17:46:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B4066F8060F;
	Wed, 30 Dec 2026 17:46:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5A3FBF805EE; Wed, 30 Dec 2026 17:45:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798649158;
	b=MSHUVedMCRxNuuz+3se4VOdqTj9QyQnxWlhgIixjdqOs/OLwPJ+dI1zpfcN6xACRkG+j
	 8OtpkhHqAuY1dvrr9drIwzqbptpczd5iUD8PcUjNn/5SAB3UVkwwjD5G/rkRArs1VHwON
	 YYq1as4eY2//i4oYvOrrJOlWQhar2QG67hQIJ1S8Sb7eTyd1gyKCQuGUeYjC8C7a4BQbF
	 bsufPRYvgHhwm5E/SG9/o8I0FjCIuq8GDcpIaqp6hBgj2/2iV+UuvYEjCiXuw7UqMkHmC
	 ybtBA/ZYUoSi0/b1R/4gCXZ4L1jYTahw4ztYEApJYJ48TQO+IVH7esbroAU5uYrTmjQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798649158;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=KqNdkGFY/3iFS59SHhye8K/1Pjyc/sfp1WVpIKh0iFg=;
	b=YikUBrHSCRr0YQtmmw2mUtaeC4JSjlNbkun+NH/qMF0wL0k5/11SCh5yCbiKEDm2he2c
	 CfIxyAAZglTByBLRViVRLnwrmy+46TCOrYlfDkg1M4VgEQuOJJgldgELDJNmWQnE0p5EI
	 MyyzPqmF7gnLxdKyqavnakFoVql+5fMcUnfglzMHPc9wA7wK7RluT2kPlbw+gjzIJVGGp
	 l96I/8rsYDifCM0LmTCzU+oilczm64538vt1cdN9pyNkR2C3LsPjpFztJwB/iK58dms1D
	 ibiLtcDHuQdAhtOngwDhqdyQHfFWc3wytDWtKlpf3c4n5WyLdGlY7jYW9ILYDg1BGMw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 08C97F805E2
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 17:45:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 08C97F805E2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f615e0d2fa9d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/985@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/985@alsa-project.org>
Subject: ucm2: Qualcomm: sm8750: add Xiaomi Pad 8 Pro
Date: Wed, 30 Dec 2026 17:45:59 +0100 (CET)
Message-ID-Hash: 5Q3TBJHRVOQXLFWTFRCKBLIKO6VRWHPW
X-Message-ID-Hash: 5Q3TBJHRVOQXLFWTFRCKBLIKO6VRWHPW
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5Q3TBJHRVOQXLFWTFRCKBLIKO6VRWHPW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #985 was opened from slwyts:

Add UCM2 profile for the Xiaomi Pad 8 Pro (codename `piano`, SM8750):
- Four FourSemi FS19xx amplifiers on `SECONDARY_TDM_RX_0` (4-channel plain `MultiMedia1` route by default, with conditional 2-channel `MultiMedia4` DAP route and FourSemi speaker-protection gain when exposed by topology).
- Dual side digital microphones routed through `VA_CODEC_DMA_TX_0` (`DMIC0`/`DMIC2` on `VA DEC0`/`DEC1`).
- DisplayPort playback on `DISPLAY_PORT_RX_0` (`MultiMedia2`).
- Symlinks in `ucm2/conf.d/sm8750/` for both the DT model name (`Xiaomi Pad 8 Pro`) and the UEFI SMBIOS DMI long name (`Xiaomi-Pad8Pro-piano-piano`).

Tested on hardware (Linux 7.3.11, PipeWire/WirePlumber, `alsaucm` HiFi verb, playback and capture verified).

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/985
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/985.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
