Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49349606A339
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=r5ScOPWR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9MeZp5q
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 09EF0601E4;
	Thu, 10 Dec 2026 22:06:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 09EF0601E4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796936794;
	bh=g8JqZvkKMZpvmfWGcjXcENxAyUAmaKh7+5CfCHXSvpk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=r5ScOPWRbr4xEVUVXSBtcXdo5tnYidDZ+FajoZfzK1/0gCeXNdGJb20FScnL+Z4AB
	 JJ5mrpM91jZZAN7a0xApz68SCKHrjMy9uiceM5m0zYU3m6lwK3rs0RtJa8T/mPmnyM
	 mdRX7XRyEOxeA6SwfIqmyoMhLYLNv7WsD8QyxVbU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8ADD6F806BE; Thu, 10 Dec 2026 22:06:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2F46BF806C6;
	Thu, 10 Dec 2026 22:06:00 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 51D08F804D6; Thu, 10 Dec 2026 22:05:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796936752;
	b=q1Ym8ddPVhi3ll0WulPktadWcrWTNExSAxFdMcGmhqcyzs9RGktGjZogHhNt3DZUQbwu
	 h1esDiU39RfACGuuNKV/DsVE/wkr9UiCcVIj/nkPQFqTUQ07/G1OIFtBnxhKCABaT04R5
	 xTYZhGcw1P+MWi8xRTI9+Z+b0nNu7B1QlKS94RffNLcwdFKasnwbrSdHuSzybW2MoyAd6
	 z6YLvuiqGZjxgMZXAOowYhZYGPusbaDzJaKPio4P3QtsoBhza4tbqbKIgMmM5xzF229Qd
	 H5d4zQaKsMXuXzIVzo1Qs5xUUMX27RTYuEcdItKISHUU+Ywv7ByeDtoL7WdiJX1kBzw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796936752;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=g8JqZvkKMZpvmfWGcjXcENxAyUAmaKh7+5CfCHXSvpk=;
	b=Fk85a1YcDgQOPCIeuf/zHsf/pUWzi6gX4kEtJrQqoBk8Xw9AoNuk5MCkD2UR8eUk8re9
	 r433685B+x62VjR6vbPrqd2XKZ1k8C+RjTrgn2DcAwy7oUh/pNxgs9MDNaMV5qBqmF2iw
	 8FdIeTYwstlU4rRXXmWQnci25DN7shcq5Ga2JcN7i3kUOX/gl/NTWtmm/qKVe0zE0VLM8
	 RHNDCudwai8utQFxUAnpNvWy+D/bsS8h43kEExgmCk0YX9vdWrn2mk1cXmWMDYt7yB9TD
	 jCWymXcszVbp2KbFjZq/CldyAvnnipd9PkgYSbVihfcBSZiwToiqg74LGcs26/Ia1pg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=O9MeZp5q;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8E84BF8021D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 22:05:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8E84BF8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=O9MeZp5q
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D37F62B91;
	Thu, 10 Dec 2026 21:05:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEBE1F00AD9;
	Thu, 10 Dec 2026 21:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936748;
	bh=R7PAhgJynV3apMfw1wyYaStJDs7tstfz2zyCuUu+7Qo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O9MeZp5qrMqvdlmRGRUWyH1am77r/x7g2iLorN5MLgCNqCnYO8hfQFGH3X+EH9hIF
	 QdASvznSCH4k9vrWmE/RFC99AmHT+BIi0Xe+4oYLsoyN98udLYTiJ70fsWl0ICPWhJ
	 xY5sv5rhjUKagB5dcn0ZQU3YAocxTKWlIwwAXk6A7cD/EkyTHbuB9IJdeAa8xjDAXL
	 T3B6/6ppaWtlWdw420WksbKZuESRJ54bET2yimoYntWDJqAmIhioXyXMAnsMWwL5fS
	 uerwSM+PipszqzSC/Y5SZxf4EKMxdFiRWAFK3T9ias0LrryeS6gXgf3MVk3zmWnOf8
	 j9hnyeiQiKr0Q==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, jack.yu@realtek.com
Cc: alsa-devel@alsa-project.org, lars@metafoo.de, flove@realtek.com,
 oder_chiou@realtek.com, shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261203071017.3129092-1-jack.yu@realtek.com>
References: <20261203071017.3129092-1-jack.yu@realtek.com>
Subject: Re: [PATCH] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI
 MS-2631
Message-Id: <179690511792.176092.8721606620174143559.b4-ty@b4>
Date: Thu, 10 Dec 2026 12:18:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=broonie@kernel.org;
 h=from:subject:message-id; bh=g8JqZvkKMZpvmfWGcjXcENxAyUAmaKh7+5CfCHXSvpk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlRTRF5U9tmrIxn+vZm6e7Pz4x/xf3dqPLtR2+j/8x/
 M11+x+s2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJuDAxMhxiiP6uosG8/WaP
 pPJ8wWlTIrWvmR9tf7KiftP5O2qRcQcYGZbkNoi82yF2+suRr1H3Gm7eeVrm7zr1p6mFhF56bAG
 jKDMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: YXTWBJJSSDSH6RDWLDJVKYDP7SAM3TB2
X-Message-ID-Hash: YXTWBJJSSDSH6RDWLDJVKYDP7SAM3TB2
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YXTWBJJSSDSH6RDWLDJVKYDP7SAM3TB2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Thu, 03 Dec 2026 15:10:17 +0800, jack.yu@realtek.com wrote:
> ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
      https://git.kernel.org/broonie/sound/c/3f7c5730351a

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

