Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E5360A2604
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=JkjUHx3S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkA0d8i/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CBBCD601ED;
	Thu, 17 Dec 2026 12:26:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CBBCD601ED
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797506778;
	bh=hyr15LN90ymASF917QwvoYqONGF7+18zNOKQLUHWu4w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=JkjUHx3SL0GJMmz8GScv0Wlj5PmBIuVg1cA8oPMRjuHmmP81/ScEf4YjERUyxop6H
	 rI0Cc3Bso4ghU1yYa8R0TySik4crNONJQwYPG2GWtEdedc5CzGQkRNlkA79H+4VB9O
	 CVwVrWizbz7wxeU3H1y9c7bf4jz0+8oZ40l9/frs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E447FF80610; Thu, 17 Dec 2026 12:25:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9920FF8060D;
	Thu, 17 Dec 2026 12:25:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8FD21F805A8; Thu, 17 Dec 2026 12:25:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797506738;
	b=I8U2CYfpWanjWjeZb6NFAykzFZ3RhnQ9K/xvasDQ1Je6eHOTAeOegaiqHtDF0BgX9vg0
	 TAvu3wnEbY0/eo2GHaU9E74sRa5tcHyBSytGRlm3VH9LbZvEb/6k47djm8byenzjj1sCn
	 BnIkVqWPXoxTG+klheU6xM2Rnxerh7fjWhuTzjiiun78tQ7qmgftHaopTl5rKKNxMxW1d
	 dLmYfGg586AQanVIa5l4wHuDBzi0x3N+iDS56K084CxgWQgvPp3/u0wuYEww8d/3cCvER
	 VNeSauaZA38KJ73xCjE4UO0ev6AaGEfpXs4jMn1KyJ7Nscw413iuJMAL0r+3wwyLQHg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797506738;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=hyr15LN90ymASF917QwvoYqONGF7+18zNOKQLUHWu4w=;
	b=IynO/Nv2DGsnRTISJt+9Oge9izb281FBoowTxPMsURHThfxNr7Ea9yfWx3h/O/xyBObp
	 /IiftQihNtazjruK7vybmxh3ql5DTw3D4neuug2VnQW0TF0CPYbiFelG53W/e0aIxvw3t
	 qmoFSELuqs1SU4Txo6Du2Ci0qdHxvYtBDVg/mwaZb2zStUAmOqXP8QrUIH2lhaqqzroIY
	 UU5jWTXSlimAiwOQUWxOrJCfEtxVeua4uG+i0YiDwEh+Eru9nvfMHZJEjGyQwEq5h/x5I
	 BvQM5Ktprktz9NRnjSMds8NEybxVmQ24lIqZewjEIBiKBJZIiG+2lVPab2P549lsbNw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="TkA0d8i/";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B13EEF800B5
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 12:25:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B13EEF800B5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TkA0d8i/
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD2B96246F;
	Thu, 17 Dec 2026 11:25:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286BD1F00936;
	Thu, 17 Dec 2026 11:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506734;
	bh=R7f5AvMdY/oAjnlW4Ma25vGu+yIs/JUxnVFyxAc1I9Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TkA0d8i/NN+/d/p4F2dKzZ5n2WjEdnbJ/0GWtBPoorckXijKChkwtGVh9AA5FsZy1
	 Mtosos0Ya5fZ1DWjtJ8RIs9CLMuLdoGQ0Wa3nkwlS8UEFkOKhhm/yWZbTOGUdmq0X8
	 +XH96Ztbwb3KjgpkzCc8JCMr5PDf+X9yF9cR4m1Kjxbq2jHGlIfDDY5utLB6Wi3oyL
	 VDV+lSSzBJGJOwt+HaXCvxgvb/yYSbueC1pnxY8oTq/ihXFQCFm8jpud9TZUoYI+LG
	 5sFFMKoiPEnu+l6FjglOVcvtBRfLHQD9L7Kj4d164VIpsNfAHd51EOugh/TKXlFOVJ
	 U3wY0ktwacoWw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, jack.yu@realtek.com
Cc: alsa-devel@alsa-project.org, lars@metafoo.de, flove@realtek.com,
 oder_chiou@realtek.com, shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261216074820.784511-1-jack.yu@realtek.com>
References: <20261216074820.784511-1-jack.yu@realtek.com>
Subject: Re: [PATCH v2] ASoC: rt721-sdca: Disable HP impedance sense on
 shutdown to fix pop
Message-Id: <179743094058.5654.2645202222702522025.b4-ty@b4>
Date: Wed, 16 Dec 2026 14:22:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hyr15LN90ymASF917QwvoYqONGF7+18zNOKQLUHWu4w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVj61uM14p9F1De4657oyiitPp+ftfngs4Hqf6+9T7T
 VNixbYGd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAir1IZGV76V++8vsro1+8f
 c7fEJm2tljV83ekttSKxIVfgWXp/yUGGP1wsPLq7FZ4z9R33qjrb8C92sdsXp1dZdy/leL3YMnd
 zGy8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: OG23CCIR2IKC7I7DRVX3PNBLGDJNGUES
X-Message-ID-Hash: OG23CCIR2IKC7I7DRVX3PNBLGDJNGUES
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OG23CCIR2IKC7I7DRVX3PNBLGDJNGUES/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Wed, 16 Dec 2026 15:48:20 +0800, jack.yu@realtek.com wrote:
> ASoC: rt721-sdca: Disable HP impedance sense on shutdown to fix pop

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt721-sdca: Disable HP impedance sense on shutdown to fix pop
      https://git.kernel.org/broonie/sound/c/299b7f66df2c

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

