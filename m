Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E99606A31A
	for <alsa-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=FkWpsh47;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecNLX61F
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 13E3A60227;
	Tue,  1 Dec 2026 13:05:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 13E3A60227
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796126738;
	bh=sm9FYwkX5xRdHuGqq5ihvQ2tV4P9Z4uMDYEFjWNqCfo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=FkWpsh473yL42l1D2ktKKeY9o2VQYZL6YQANQe14a5/PUDlM3uCgCUAfvwc0Q0qkm
	 L/SbIxHo6T1aYdYB2OfTY6X526vcn5O88OMbNL6ofJLQ7m6EGmicX5UA+kJPuxV/nb
	 Dj2coxc5l7WcFLQORl9JnnoITbPyXe723I5cYEkc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DD335F80601; Tue,  1 Dec 2026 13:05:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 72DF2F805F6;
	Tue,  1 Dec 2026 13:05:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ECD40F804E5; Tue,  1 Dec 2026 13:04:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796126691;
	b=fzQZoJ2lbjYxQz8ZdIp2btOetz8xMIxaDRLlCXWbAmbWdO5qso3jFgTrvmcTJ/6z13ip
	 xyjvYxEQAHGcVeIylcgoJocRESLo0M4vcvJxpZmxvKOTy28KyP0Ht4xcoFIvFI6wpwTKC
	 kPpHDI4an5RHMMpMFLbskG9YvIQCw9co8DugpKIaQpeGAWX1gDGADb6Gr3IYSreRO9psj
	 cIYe4vNSz3VVJeMW9eASVU4yqqx1aj2RMWXMUDELLhfrP+tlmdlDBrBls2JupipP0UC/J
	 bo1nV1uNYHTKl28JJnlDp/yy848aykDidjLOOCD7F9uFFrb315ZnM20RGVEMl017o8g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796126691;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=sm9FYwkX5xRdHuGqq5ihvQ2tV4P9Z4uMDYEFjWNqCfo=;
	b=Ty1I8yf2X5XgriJ3aDypzASzh1Gd1r9v2MhGr+uR5br8ccKLMDlFhOb3NoGoPAda+4iH
	 to0N+ss1rxYk72gl4tuo/XAYlsaJUx55K7OnX9br/vxVd2J/sQcrhxUq0JfpVitMJ1Qbi
	 tbttIZuWWUuNYFti9YK3pD1uGO8EQpaWdUSsXqBEOnUE4MRKqGeKJhwKMLWIsjRQgJLwk
	 oe+WQx07jOZ9hoeI0XtH3luslPjrZdpvFWtLhbk/BUWorK7adaljw8lY52bICTIZa90Vt
	 aGH9TLtzsne0TbMNEO9eE0WNpkqkWdwp/ftXMmFo7vs9lG6n/j6zvhAnrUp6qKH0g/g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ecNLX61F;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 89638F80537;
	Tue,  1 Dec 2026 13:04:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 89638F80537
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ecNLX61F
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F33F960D55;
	Tue,  1 Dec 2026 12:04:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD131F0089A;
	Tue,  1 Dec 2026 12:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126687;
	bh=FW8mMJBCphlD0uEuao+iowjnb89cpP1v0jG7W+vZGt4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ecNLX61FvL4LYPkfmVsrm0F/lGRyA4r56f8f4swBqBsCKBCQhIX7HbhdlhZyCPdYy
	 OTqO2MRJnnWc1AmwQxiH/dh7tP4Mb20EVBIeEOuAkcS4NSgM+kug10pTYQBeMo+wuz
	 C+oGiWOtERsLiGz1cA7WBNAPhuIN7uDG8osmP1aG1hzUgeIFlJPskGgzJXoqNbKsnb
	 P7tZ8EOhjQOCwK7syYlB7GZeUINr8v/MA/JgJC1H3Q5pH0O4+gKdLxTi4GHbDHBXrQ
	 pL7I4RwjCfBY3RW2QsElb2YLr6qq/xgKznaEj0UPfZBs754Gv8dYiu3TQwC87ZzcMC
	 8Z2XXMCHyX8IA==
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
References: <20261130090246.3653208-1-sravisar@amd.com>
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
Message-Id: <179605584962.253439.8721615617064431623.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:24:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1604; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sm9FYwkX5xRdHuGqq5ihvQ2tV4P9Z4uMDYEFjWNqCfo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tt920z39+PvEpQw2Iew/FHinJu5usIwTvHFf7NIVx
 rd+y5dc6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBELqsx/M9smtYyy3DG7GvG
 XI1flzT9d7yUej5R/mxdW/lRv9Oc/csZ/unqv159qmFG6H/dVeGp69PdTLZ+klM4G3m5P6Vjf2r
 STHYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: AZU6UWR3QVCEY4R2YUBPI7GWOM2JZW4D
X-Message-ID-Hash: AZU6UWR3QVCEY4R2YUBPI7GWOM2JZW4D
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AZU6UWR3QVCEY4R2YUBPI7GWOM2JZW4D/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Mon, 30 Nov 2026 14:32:21 +0530, sravisar@amd.com wrote:
> ASoC: SOF: amd: acp7x: fix S4 resume with ASP carveout firmware loading
> 
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
> the ASP carveout in DDR. The carveout loses its contents across S4
> (hibernate), but on resume the loader still SHA-DMAs the image from it,
> so the DSP fails to boot.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: SOF: amd: acp7x: enable ACPI target power states
      https://git.kernel.org/broonie/sound/c/8d1e5a7a1b58
[2/2] ASoC: SOF: amd: acp7x: reload firmware from disk on S4 resume
      https://git.kernel.org/broonie/sound/c/f256500eae71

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

