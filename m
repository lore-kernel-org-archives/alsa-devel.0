Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AEB606A321
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WigojgUm
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6042C6021E;
	Tue, 15 Dec 2026 20:37:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6042C6021E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797363462;
	bh=Uk+1rL1Qe20EbGF/dgYmBRyNUa9zy/p544ajylUSkrU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=WigojgUmxu/sEHDgVBHJGZdKKNuRRgp4OE87WQHGEC7R0jQvyyUwc8wePGfOfzWLQ
	 g2hpQOZAosvDYHi/MFUo+5P2oDyNVOw8Ofx/AFuiuQaVsEU1mtVGOOU2Hzf3HPSnfg
	 xVZj9tN5qo46x4b4cWkRDOAEToy9O938QzhYr6Ow=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 198C4F806CC; Tue, 15 Dec 2026 20:37:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ABE8FF806B9;
	Tue, 15 Dec 2026 20:37:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4622FF802BE; Tue, 15 Dec 2026 20:37:12 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797363428;
	b=GrA0FDuEDGL9VyvP9vzZVkMjceQiXvS4kE+i2kapkCW2o3RfE96QluW+L6nHwWmUJeJF
	 mZMx0sYYD/SvmZvrKp6mAF04jJ11hfqqkwtT48ZCGGeREA0B9fQYZXGfh4wuRgVnM5eDW
	 OQFrSo03Al2ddqscYveb4p8okF3iILVG7Sc9ZlhremvTOVbjSVufTYpZVO3++YQDNx0k5
	 wAacjDaD8iF3izdMiQW3ly9emx4L9sOy8LQXhjZSS1Y38sibDzc7TGHMYAmIffa9QFqq+
	 AY7xB9WJEm2FYK5Rkh656ZaZJtOuMwE/fwrRS5agSlXUzDx7ILszIF+xl1ChmIZvK4A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797363428;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=Uk+1rL1Qe20EbGF/dgYmBRyNUa9zy/p544ajylUSkrU=;
	b=IV6y7ZJ8sJJxkSGlA/DACeNEqVBgebuNzXLH2x72ZDI5jAFrCSlfB/aN/fbIsNAozjck
	 AbtdyBCfQxUdtwr8+AOvjfn6Z6DMzzJFw8Qe57EnTvyzmYAP8IqjcomznfrSQuC4jxR8Y
	 fsSPAKwL8H4kqOELzHhxEKqr0NAqWOGv8von6n+ZQSEesJgbSYzwaCUtKEz0iAOOP849G
	 rbjr7rAJcb5kO9XzcGCVuxpfWFSrh64tzrWKYJVq7nCSJtSfaA5yDLFB+VH/JmTMV2qfh
	 T9wKWwDUl68Pgo4FrRwKfTZdLAOAETNyQd8iT5Hqfs4FYIOB504gu9QRTWynDDpGZVA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 65D3CF80162
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 20:37:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 65D3CF80162
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f18483a8a86c00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
Subject: ucm2: Intel: avs_dmic - use 2 channels on Atlas with MrChromebox
 firmware
Date: Tue, 15 Dec 2026 20:37:12 +0100 (CET)
Message-ID-Hash: 5PFCYICBGQUHWBDVTX66YXTSXSXH6JSV
X-Message-ID-Hash: 5PFCYICBGQUHWBDVTX66YXTSXSXH6JSV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5PFCYICBGQUHWBDVTX66YXTSXSXH6JSV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #958 was edited from timrs2998:

ucm2: Intel: avs_dmic - use 2 channels on Atlas with MrChromebox firmware

Google-Atlas-1.0 (Pixelbook Go) is linked to DMIC-4ch. That matches
the stock firmware, whose NHLT declares a 4-channel DMIC array [1].
MrChromebox coreboot firmware declares a 2-channel array only [2]:
the PCM then offers 2 channels, the 4-channel HiFi device cannot be
opened, and PipeWire ends up with the card profile "Off" and no
capture source. The same failure is reported in [3].

Add a Google-Atlas-1.0 configuration that selects the channel count
from the DMI BIOS version: 2 channels when it contains
"MrChromebox", 4 channels otherwise (unchanged).

Tested on a Pixelbook Go, MrChromebox-2609.3, kernel 7.3.8 with
snd_soc_avs.obsolete_card_names=1, PipeWire 1.6.12: before, no
source; after, a 2-channel "Digital Microphone" source that records
on both channels.

[1]: https://chromium.googlesource.com/chromiumos/third_party/coreboot/+/fe2dc61b9a585bffa67025893f5c731d143548f0/src/mainboard/google/poppy/variants/atlas/nhlt.c#23
[2]: https://review.coreboot.org/c/coreboot/+/88082
[3]: https://github.com/WeirdTreeThing/chromebook-linux-audio/issues/370

Assisted-by: Claude Code:claude-fable-5-2
Signed-off-by: (the human; on the fork's commit)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/958
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/958.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
