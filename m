Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C494606A324
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QD+Dws+S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc7A6X+x
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 19F60601EC;
	Wed, 16 Dec 2026 15:17:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 19F60601EC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797430675;
	bh=Cqn+IeYkYxKMnc4N+HGY+Ou3VfKCqLIprOLaZpxBlFg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QD+Dws+S2VGO+8Kgv1P/6EYSWPylFOsCjaVAeWuINjaIY+ErmNx3hcu/YPBYuYu+8
	 8NifVo0NONdwGHoeRI4wzKzvWB2GfTRCYtqB2e+rvDZVtFqR5QTTACwX1nzCRyzL65
	 bsj0aBhjYAmaj/xwwSPsOHE1V8+9/YUeh8u8+LPw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 666B5F806BF; Wed, 16 Dec 2026 15:17:21 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 81074F806C6;
	Wed, 16 Dec 2026 15:17:21 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7FB98F804B2; Wed, 16 Dec 2026 15:17:15 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797430634;
	b=RyGdaepEW9JkxXhV44zHkD6o4gtRJ8l7zRe/llfGNDwHILgrIn6BxpUiepugJyRk4LpZ
	 eQHJfcx2Js5EAFw9tokONtrLRwSiQJ0tQWltivXACKjbsSjcymZoV3tj7HnBPhXkGnTyU
	 wzXz0MbUisGOdYm3H2OqGkYe4VxxEtiglNQO2hFJdvaz7jAxFD4S4nKbnL5r9+3wxpeiH
	 ORAZLFewebIBRRVcG0To3TSLeB6hmMQplFVrBPVeg91v9VXVMD4XNVU+Q8CIA2E9EgBbB
	 mrnrBlN+eWjE/m5fV2V14MorJXqbt6X+IIERJno8108kaU6ryfewl1SoAUBjtVuglhg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797430634;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=Cqn+IeYkYxKMnc4N+HGY+Ou3VfKCqLIprOLaZpxBlFg=;
	b=h8rjYc8g133xGnTVokKLutybgF/9FAdetL1xQe3CdiwEGuZ6DMSCi0kp5KQy961HZ7KI
	 2zd1oThgfaDe+/FTl2pMMGYPWLu/uVl7aDWVUvjlBXT2quGQTP5FCzXnxGSEuJ1/6kU8R
	 K4GFZq09muMZcOBCF7Z9NtmIFvNsfp0Ge1wCajnLXewfg8DBETpOR+rna+k1rBqiypQ7y
	 sj8S30z7sBNAXXL3BLIrewze/6dNGLrdVpggB051pLKp6PFLy/BE4SmBxFVMuWnVdSAiK
	 K+vjzQf3VrfKqN0Z3umNWWwgClBqzsPt0W1MvWuq+wHidlWCtfJ+9y1QaN6ImHG/SXw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Qc7A6X+x;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7EA11F8012A
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 15:17:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7EA11F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Qc7A6X+x
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A2FED437C8;
	Wed, 16 Dec 2026 14:17:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DAC01F01565;
	Wed, 16 Dec 2026 14:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430630;
	bh=ovquiysfL911VAtGS19O9AU9bq0z349J1//Dtko2lZ0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qc7A6X+xngOjzGNIaDWfDwQMmaZXuS/+7tRr7u9vTdkV3bRahkgFYujHEuMAiW2tG
	 DMP+fHYvqWFnlNl4bqjx01fVMqYmo0kN99iAhM0ePVL/RvxjFl0obda9J2Oal1BrYi
	 iAKj/p7fzBB+4rnCn83tN9mXKnkskM046z0dM2pmHxOpksJZFqId08aJm8CnaEW7S1
	 mOpYRTLIVPiDt+kR3VkOGgWBFxT9FORe9OAKMDucYkoKY77Ij4DnS977026ci9YkTg
	 6ofIUIQp3sQJC24JOtj1z0vBGPpBWrD2uYb9ubNuSlvVY0zqEJtcPoPVXhBvRfFBTn
	 gRnX4DHsNEkUg==
From: Mark Brown <broonie@kernel.org>
To: Neo Chang <YLCHANG2@nuvoton.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, robh@kernel.org,
 krzk+dt@kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 alsa-devel@alsa-project.org, neo.chang70@gmail.com, kchsu0@nuvoton.com,
 sjlin0@nuvoton.com
In-Reply-To: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
Subject: Re: [PATCH 0/2] ASoC: nau8310: Propagate clock config error and
 support NAU83G10VGT
Message-Id: <179742522775.5654.4311434451719668803.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:47:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Cqn+IeYkYxKMnc4N+HGY+Ou3VfKCqLIprOLaZpxBlFg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV5iY9XF7MYeP2e95ahuWOB+S0eN/zStuHsc1U27Vh5
 1fjm29ud5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAij34w/BXclP7iZL+vTZna
 BKV8x9eKjYeXHF34gY3Xp7qcZ8n9PasY/gpwP8pfePG/hY3UxjeH7WONtNVvl/8qUtrIeiA59+r
 6PWwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 533LEEILEAC7GVEV26UU6JST2XYDVBOW
X-Message-ID-Hash: 533LEEILEAC7GVEV26UU6JST2XYDVBOW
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/533LEEILEAC7GVEV26UU6JST2XYDVBOW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Tue, 15 Dec 2026 09:21:55 +0800, Neo Chang wrote:
> ASoC: nau8310: Propagate clock config error and support NAU83G10VGT
> 
> This series addresses a minor error-handling issue and adds support for
> the NAU83G10VGT silicon revision in the NAU8310 codec driver:
> 
> - Patch 1 returns the error code from nau8310_clock_config() directly in
>   nau8310_hw_params() instead of overwriting it with -EINVAL.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: nau8310: Propagate error code from nau8310_clock_config()
      https://git.kernel.org/broonie/sound/c/bc5d89e8c20e
[2/2] ASoC: nau8310: Add support for NAU83G10VGT
      https://git.kernel.org/broonie/sound/c/c79f125919b5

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

