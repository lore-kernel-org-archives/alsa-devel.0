Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5193C606A31A
	for <alsa-devel@archiver.kernel.org>; Sat, 26 Dec 2026 22:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ggrZUam9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7fRVffz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0C55F601F4;
	Sat, 26 Dec 2026 23:10:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0C55F601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798323031;
	bh=aOXutbnwCGhJzFI5DCDxhkH6/hjsGNuU77LY+CnIkhM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ggrZUam9NWPR6hU9r4yCdQ3bdAFkrZmvj6hDkILBhylGloPMNjwkH7gmxI17KU2C7
	 J/KGcqLtYq199xQN5My+e9Id+zr26rS4uGd9Sdj5QbgMfb5ok4lrf/g0F/S56t0/ZH
	 G9llJlkuXaZCG/1Otdgl6JSXiMEvPUfg0i/9EDVY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D8C3EF805F9; Sat, 26 Dec 2026 23:09:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AAECBF805F3;
	Sat, 26 Dec 2026 23:09:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 318D2F805C7; Sat, 26 Dec 2026 23:09:52 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798322991;
	b=HQB/6y8o9ljiXT0q5dAmV/3lDcj1uwcKqfN6T7SlcOkHobHYljRyMk8Xve1vD0vmue0n
	 A5JqVsUFNnxLlO/gP8Ax9DBCNgB+JE0nlXx3G/fsLXK1Hu71Kdn2wuGrdm546dn+r7HMC
	 D8GEUD3KnAFXE+rZQ5r1LnH3ETMoeD92e4QPFuFSKVZjdEhvMkrV7WIQDU8nQQRA29ci8
	 DaSuj8y4gMJ8BnZi2iNLas/kyFoP9ye4YMnUGazUiVF5H7NyuPw7ihc7d8JxSBPCBnzfS
	 pP4GnHo9NhKa4a3OOx/p/WmXkqKTIqRPYt/ABC/E9qjNEEt0x9wQU8gh0ApEzjhEzvw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798322991;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=aOXutbnwCGhJzFI5DCDxhkH6/hjsGNuU77LY+CnIkhM=;
	b=EM1FjCvvxm1EK+Zvm7JNDikWcoOKTUZz1tKSXL+Kiv7xu1drkgHBf00X/mbafI2EI8Hq
	 LbypTUv1CHRI9HYlx/D4l5fKre4EmftijmrtRDpZATas7DPdjQDbnMQkH9O5fp11YtKb4
	 5ENbRgpQp5W9yNvRC88uhPfEd+8TlftN0UF7vCcZKROc/oHnygTYzTeRslIruT/APn9Bz
	 3kvhxJlrE3chX8oL/+lTl5IEQHyMKw9/SbwUWL2EZQ4KGqIg0leyuEykKxKnexhPnH1e3
	 rdGONYnKMuLx1iwC9sbxu8iyHoGUfcLmtMKgoaxdcH0h6UmMDYx+HFEAkN7Hh7BdCYA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=g7fRVffz;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4DCF5F8057E
	for <alsa-devel@alsa-project.org>; Sat, 26 Dec 2026 23:09:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4DCF5F8057E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=g7fRVffz
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFABD60416;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AB3C1F000D9;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322987;
	bh=6D0hTj6hGZ98pOM4W7pAr/4FapOtI/5Q1KeEjCPjuG8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=g7fRVffzjM4exQC/3Ly6nsD8mzcfHh46+pGwyDqX5gGNyp94+a8KwUk6dtuFT7oa1
	 jtjC1JeIXp/HcejN3gbVeffPWjeGRQWZ5ydGL8ihddRTaYfX/rxQTFb39yLnuLk0bE
	 WeaCVafd8hBYTn/Io9J639pMcFeaevlojY6f6kxqrbcnir082v7aXQsV+nEG0fZb3r
	 UvUlMjco8CEo87KwSzTUxaQyvUGpXMDeJmdEuJfKtJsnl1sHkv0LmGDNM7xl5F469U
	 n7SaO/6DYkPIBUQcyDLewsOPgTiPJcu3ha9eB/QttFOh31E1MKNPYTLuMxv9PVwKOs
	 ZWigthm1r/KQw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 873DF3EE083D;
	Sat, 26 Dec 2026 22:09:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, jack.yu@realtek.com
Cc: alsa-devel@alsa-project.org, lars@metafoo.de, flove@realtek.com,
 oder_chiou@realtek.com, shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261224053339.1655770-1-jack.yu@realtek.com>
References: <20261224053339.1655770-1-jack.yu@realtek.com>
Subject: Re: [PATCH] ASoC: rt722-sdca: add speaker quirk for Acer SFP14-55
 and SFN14-55
Message-Id: <179812473636.962067.5214715020309966656.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:05:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1157; i=broonie@kernel.org;
 h=from:subject:message-id; bh=aOXutbnwCGhJzFI5DCDxhkH6/hjsGNuU77LY+CnIkhM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrDWnZD0pUss4POGB0+Itx+s5neIj1zlpOOclmhUKx
 l9PEv/WUcLCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIn4/mL4sWCileLEz8W+Rs8d
 9PbZnNs668i9vOWn/Q32SmbPVHdaxsiw8rlElsKn7suvHu7luJh0km/R/D8f3/kcMvscZrzfq7K
 KGQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 2RFEMBPRMJDU44QF4VT2JENDTOG6PUKO
X-Message-ID-Hash: 2RFEMBPRMJDU44QF4VT2JENDTOG6PUKO
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2RFEMBPRMJDU44QF4VT2JENDTOG6PUKO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Thu, 24 Dec 2026 13:33:39 +0800, jack.yu@realtek.com wrote:
> ASoC: rt722-sdca: add speaker quirk for Acer SFP14-55 and SFN14-55

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt722-sdca: add speaker quirk for Acer SFP14-55 and SFN14-55
      https://git.kernel.org/broonie/sound/c/3f334f0b5cde

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

