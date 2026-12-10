Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C064606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=a4vtzpeJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1DnYgX7
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1C109601EC;
	Thu, 10 Dec 2026 23:40:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1C109601EC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796942419;
	bh=gHaGAyidSWuhw89pf5Tj8m6gp9K6fFUs/TnWqqbD820=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=a4vtzpeJa9pokrEvLcbHF8cb4vUXDmlUvKDOaqvMbrRzfrFSqn8PGeGNi0UuKpFBH
	 rDjj8CyD5sIfulv8UCVT+ZVSqQOPS91Cqi7k2PY3CTU5ac60KTY9UgDp6fJmryPg0l
	 YX/20zF9qahQcH4z6EDDXmIfmWtrVImWxs0Ei8ck=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DB188F806C8; Thu, 10 Dec 2026 23:39:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5B4C8F806C6;
	Thu, 10 Dec 2026 23:39:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6AE6FF804D6; Thu, 10 Dec 2026 23:39:37 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796942376;
	b=UfZlgK9+mV7Lcx52BVxHL3Kyc/+WS6wRNRbCpBcyxthYVVQerN8ZQJBQS4amIVRs+5d/
	 fgLKKX200lb2oiHOIF3AuDSzuw45ZRTMvwaUe4spMEKglY+/qzATYNPKQ4wfZSa8cCmfi
	 hNN5omuXDSIBu0AS3caCyIRMNE0Q4B2lGgQjAKsmkFbYCWW2zVKw84odD1j6q3yc43w/K
	 Wp0SKq6gatA6qj+WdSU+K3R4HhFPg0HC728HH0cXpFez0woY1Rb/mZtHUITajLxgE70Cz
	 9DtJdpFRX7g4OdkeN8o/e7Ca/t/MHPbaSNCg+49ZtRyDeiimc7X75K2y3BRhtnxNRkw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796942376;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=gHaGAyidSWuhw89pf5Tj8m6gp9K6fFUs/TnWqqbD820=;
	b=SLQEdlhri1WMChqD2xVlUX2DN+ynQyxC/i/cnHr28IHp2UTyR+xxjV3BZSJN8Q0CJ5le
	 PXLCo6XrXyTBKhpVPaUz5a7up+ckIgaU2rndI/dnsc7GpiU632pLVEvYyiemfNG3F2GyU
	 OiNKCwKrIkLT6XSxe17wddsKiHPu+rvUQ/eVeL06KUC4NyClTU6USgm/zESNNa0faurRn
	 +RO/7ZdIqpZAiTTyibIO/ZlKTuijuDgNaQS5AvbeGyNUT40VcjAw+I14WwuWIhQFsH+z7
	 pmK9Uc15uwUVx9cXmgdW9/5ZyFN3HQfSZtvYE4JPaEomq1JKEpIAiIQmCmzJXr8wtNw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=T1DnYgX7;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0FBC3F8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 23:39:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0FBC3F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=T1DnYgX7
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EA9D60D30;
	Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900641F0092B;
	Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942372;
	bh=bjXDuaQKDgrCNKciLLRYyJ0hfBqrH8fZcugE9bxXSs8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T1DnYgX7YqTHRAXL/+Pd3D/fwc+4JQ8dHi648qszT4EQhAAjtTNZ5KIr64z4dctcx
	 /GKTaaxd9307rRqkA53RhuJyqnEsv86hpPSkWdeOiPIirpXfo3f5ZYR/TNl+6TYrcH
	 nNXH7twNMAhywZAxxN7k8tsXJwkqoWdbi3aX4+m6qzqCLQpcDAKrkmvS+S4xynqBEw
	 5jm318CBH6AeF3kX2LSltmwLG4/mu1eGtqUSP4qbIDJD/eRzQPLnqur8oaVGbQu4if
	 2IuaDnPY8Sr2sWwdvXatg1kNd6HkOyVVuFGpEWqPLELuYnulotrlE+RsUSf3OSWaok
	 TQ07jchYvE9TA==
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>,
 Vinod Koul <vkoul@kernel.org>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
 Maciej Strozek <mstrozek@opensource.cirrus.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] ASoC: SDCA: PDM data-port terminal support
Message-Id: <179691961429.176092.17801189284692629588.b4-ty@b4>
Date: Thu, 10 Dec 2026 16:20:14 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
Message-ID-Hash: I7ECZHTMD5VHP4DFQHMH5YNZP5OLMM54
X-Message-ID-Hash: I7ECZHTMD5VHP4DFQHMH5YNZP5OLMM54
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/I7ECZHTMD5VHP4DFQHMH5YNZP5OLMM54/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Tue, 08 Dec 2026 13:45:41 +0000, Srinivas Kandagatla wrote:
> ASoC: SDCA: PDM data-port terminal support
> 
> Leftovers from the v1 series [1]. Patches 1-3 landed via
> sound-fix-7.4-rc1 and patch 5 ("soundwire: stream: skip bps mismatch
> check for PDM streams") landed via soundwire-next as afd88e7ad781.
> What remains is patch 4 (the sdca_asoc_dai_is_pdm() helper) and
> patch 6 (the SDCA class_function tag that uses it); reposting the
> pair so the branch can pick them up.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
      https://git.kernel.org/broonie/sound/c/eaba8a7e396c
[2/2] ASoC: SDCA: class_function: mark PDM data-port terminals
      https://git.kernel.org/broonie/sound/c/d43ae3ee0a10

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

