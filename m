Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05EF606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=M7EEgWKb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H804R5bg
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0D3BE601EA;
	Wed, 23 Dec 2026 02:35:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0D3BE601EA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797989743;
	bh=qZakv8Tve+WUXoX47SYCcWlIUHUxkm2/lavP9J9bQn4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=M7EEgWKbRccjaf+yq5M12BBy8b1/ET52VphwDSv1hF/XEK5dY5sjhwXWqMGcQPQCG
	 Lqj9H5EpSU5RogEQeDShOVqiS2FgoCX3V5rIEV5fylkf3iZfpblbWJwoAPjepPiZ+f
	 UTez/jbB5ivsjdHQHk6RX881vfX37KNYlFNmVI+E=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BD37CF80613; Wed, 23 Dec 2026 02:35:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7E728F80624;
	Wed, 23 Dec 2026 02:35:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CDB11F80549; Wed, 23 Dec 2026 02:35:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797989701;
	b=BWX2cATcW3Azlt6dHGqqEnRMp3kSEkxdQT1KKQ1sKEJp2iHGilKt8+6ZLoybZvyGYEJf
	 FYeUNzP9mnO2nQjR2AgnXqo/qnV+IhDOjh1FnRupVe/JmrLSlAKVKzc72f127h2NMgDew
	 OhB7+qrGsfokK+UKuw+Zv69k4/Zi9tBz774g55R2fA0vJqCL1m7F7LQhgvtfod55eHB7z
	 LCbqX2Kw7HNCoPHyYltcFnk02osboSgVn+r283RyVW6mxlBAky7JFmam/uEsGKgcUrNh7
	 vrUVGS0P8x0qN4b2H+XvJTlqaQF2ni+uyyKiUtOZVp3uYdudAk0mTskOWDIwyFcYMcg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797989701;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=qZakv8Tve+WUXoX47SYCcWlIUHUxkm2/lavP9J9bQn4=;
	b=P5uXSYSH4sKNfIQaiOcxaTYHCupMdDOyg4hFYVi2OfDfPMXhOvlr2MjJHfnDr9bIUDbS
	 1HZ5DGQ+qI5HtW6M//18yYGs6FXJ+n7TAsLA+YVbnEdIILkHyTW8dY1ut04hsLGGFT2dE
	 urGcdjWy5zuBQp8E+JUK+2rWgcxCIEs79f+bgYkNyjrTuV863Aa5uox/4qJcbcU1TCBUA
	 FZ2dwIDbDl1r6Ize1z9gaepRurfi862CE5zkBbGpDjIpM2n3w3gcWNVtFg620xDuMYVaV
	 TR7WCXtRLyCUdAOx/7MxnMdMCdCp0IIpylhgzJZmDe8H/OvtIpUDq0XcSnZOAwQNg6g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=H804R5bg;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7297AF801F5
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 02:35:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7297AF801F5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=H804R5bg
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D26A601CA;
	Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D896E1F000D9;
	Wed, 23 Dec 2026 01:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989698;
	bh=Or9mUXOXlRbDY4kbb4Fblp4vMKvw4EVX122WJb1H9Ww=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=H804R5bg4XDzXkmhY4U9FAgpZPz7LKBp4FRjdyX/MocnUgohQdwrYctX0ysuxnxkk
	 dwAjtK8MHbJibrHMdgOOwBrEj1/Zzfik4NhXc2Gc3GRx0q3AGQ6jl8QOAuusqSUnCY
	 6zleWhLix81YfFqQZpj1OOQl2SZLx4boxQWZZxmeV1DEyEyZEO7g6Hi+1hIGT7C9BQ
	 tP2oam8Hc74xRhSLO0UfEglIDmWoOeDzH3n0Xn7SPiwCOHooGDPeESZv+iklch0wvB
	 ej8C2NjKEgZi/llr+5fiW5CQBDNouHkVSqRZhBNJcXmDf7q/7Ia7qXf+VWDup3PaG4
	 MRTsMphBxjZrg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E764A3AE1745;
	Wed, 23 Dec 2026 01:34:55 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, jack.yu@realtek.com
Cc: alsa-devel@alsa-project.org, lars@metafoo.de, flove@realtek.com,
 oder_chiou@realtek.com, shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261218065404.1078047-1-jack.yu@realtek.com>
References: <20261218065404.1078047-1-jack.yu@realtek.com>
Subject: Re: [PATCH] ASoC: rt1320-sdw: Update temperature calibration
 setting to fix no-sound issue
Message-Id: <179795005109.962067.17626039409309269231.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:34:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1181; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qZakv8Tve+WUXoX47SYCcWlIUHUxkm2/lavP9J9bQn4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1Ve3j8zpO3CuO0FI/W9vd5nLFf+6D5iirtfZh/+eLN
 5w0Wju5o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABN5w8Tw3ylO9NmygktznLet
 Le+wCpy0M7trhhPnXb/MrCgR8V1n2BkZGrIqZpxnP/6v1291g+nBa3/vSc18ODvnq1RHTsjXyyk
 xjAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: KHAC7MFLKTYC2TMSSZZVAABXYASXABW6
X-Message-ID-Hash: KHAC7MFLKTYC2TMSSZZVAABXYASXABW6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KHAC7MFLKTYC2TMSSZZVAABXYASXABW6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Fri, 18 Dec 2026 14:54:04 +0800, jack.yu@realtek.com wrote:
> ASoC: rt1320-sdw: Update temperature calibration setting to fix no-sound issue

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt1320-sdw: Update temperature calibration setting to fix no-sound issue
      https://git.kernel.org/broonie/sound/c/7ba1e1177f78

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

