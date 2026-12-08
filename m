Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3396A606A69E
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vmG8Ag4L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU0GSgXi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2B170601D7;
	Tue,  8 Dec 2026 19:25:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2B170601D7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796754337;
	bh=mUQ2j4v2BIEChI+IK27JG+kRdWste8/wVhwEcYhmMCE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vmG8Ag4LwrvRyBE72euTXtjsOogSBcJ0Vn8R0IVN65fTe4sdRHZoYQO3E1XUdwmGT
	 u49//6iKylKIeNfdqRgChQllf/Ysm37WzC3XNSnIt235N8xKz9bq1V3fdQ2Xav1xpU
	 zIaUk9Wet4B4o++oeJtik8+sKNfmBQ/1WcNBkXaM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E1893F805F2; Tue,  8 Dec 2026 19:25:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 29768F805F8;
	Tue,  8 Dec 2026 19:25:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DD51DF80538; Tue,  8 Dec 2026 19:24:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796754263;
	b=GIumxQ0xCq3exRqBOvCHTw8VSd0i++KN7xMGFbBLD2Wf8pmq5TX/5WoqPs63fHVJqoQY
	 PlrbKagSnBy2GQ3tQYczZl/z35yFICHf4muhWpl1Ty5HJuWqLpgZ9Lh86x8zq4eBudTez
	 9igr9flxYj8sEUYkHdZHs4uOKIqoWC6/HKUIsxrZsbwZ+RXDTxhfq1cEUUHl0KAOv+jsU
	 v2A/YkALJTbAgJGJqyi7aaqC3KgccKBChJHD5msaWdeSOgICvMiHUeU/40s95F3f0FeMe
	 4NWbJbeQAioAP7jc67n7UGfBCAXnusotIUhcShr87pTtm4R+Ru+T89X3c6fle8pAroA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796754263;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=mUQ2j4v2BIEChI+IK27JG+kRdWste8/wVhwEcYhmMCE=;
	b=gr9459Pek/D65HP77KRZ9hZ87gQ3ZGSrk8K06RX9a7zYaZ3QPQ6ufiqGB21r/d66sEIV
	 i6zql6xOkxnebexsmCU0uG2AdZ/g4rJS0lCxtr5DY549YXY94FgRZi+rylU1fWUc/JFYi
	 Nu9+D5sg4cBBoGvaynZXJoJKNp6PEMlit1r/Ke9qXYUpY/Dg28zRAkz2Zktm8L3k1oT5i
	 xt2Dj+Sww/bL4xrxoRwIgSjgxq8+Uw5RkxM0EFmahuEtXFMUu5dQ/43CfgV6K3BUbZykr
	 1JsNsV52fbWAOZXy8sZ7rOKE5OB2VsO3525Bj5ILoioFrBWZ7xm9qQd9bfX93bVRAvw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nU0GSgXi;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 91FA0F8026D
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 19:24:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 91FA0F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nU0GSgXi
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D62E640587;
	Tue,  8 Dec 2026 18:24:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402001F00A06;
	Tue,  8 Dec 2026 18:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754258;
	bh=2LtQ9tmFat/Ye/xscTCvOPloo6Ddv/N/7PK/J8yeQNg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nU0GSgXivaiMXt9rtI9LUGBU6AP1G7V2CYWHY8VUuz0yL6L8wb9N8jWWDtWktFATc
	 aSX93yiiiI0LGYvgt71yZTXVJkcLAf9VU9VsBMFDNMMC9VqvzQV6AjZ5WmngqIAOx/
	 HWH23cXVvw9RQgr1Yd9uEiAR++tFPiWzQPbLxgTLeFRTK5g1ZNYn0lTv/MyKDk5evR
	 pYnHHcsjYPEkhsf0jhY/qY72nfIme9AZLOVwiMBv/9MvJUQ7qiVYV2dAz0Yzx/DTU/
	 gm3sZHxOoh+H/lvf3zaR8maOomk2egW8ubueNlmorp5dKLLit3zqDfk06wj5JU/91O
	 I/zH5NN68N8+g==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, jack.yu@realtek.com
Cc: alsa-devel@alsa-project.org, lars@metafoo.de, flove@realtek.com,
 oder_chiou@realtek.com, shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261208072555.3733015-1-jack.yu@realtek.com>
References: <20261208072555.3733015-1-jack.yu@realtek.com>
Subject: Re: [PATCH] ASoC: rt712-sdca: extend settling time in PLL2 clock
 patch
Message-Id: <179674597362.6344.8364810864853875572.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:06:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1141; i=broonie@kernel.org;
 h=from:subject:message-id; bh=mUQ2j4v2BIEChI+IK27JG+kRdWste8/wVhwEcYhmMCE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlvP2nrb6z+w17yYNe85uyc1k3bi68FX1oR/00tRmzu
 PhUf9Qs7ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEQqYzMnyd8lf4/PPNtyYa
 zP0VYK+RKx6gtdlEI0paPSlgdlZochjDX/m11zVXZmzblrVG+7i8vv6r1XPYDzHvNVm0y6Lz3sv
 Cv6wA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 4ZF4GXATRELRV7PZL35IP55BYZ6UAPD5
X-Message-ID-Hash: 4ZF4GXATRELRV7PZL35IP55BYZ6UAPD5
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4ZF4GXATRELRV7PZL35IP55BYZ6UAPD5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Tue, 08 Dec 2026 15:25:55 +0800, jack.yu@realtek.com wrote:
> ASoC: rt712-sdca: extend settling time in PLL2 clock patch

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: rt712-sdca: extend settling time in PLL2 clock patch
      https://git.kernel.org/broonie/sound/c/3dc8e38d1bf0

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

