Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E67606A327
	for <alsa-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=n/wCXnrP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/GCsIhQ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7383A60203;
	Tue,  1 Dec 2026 13:05:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7383A60203
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796126757;
	bh=Mw3pYiCrTjmZjejXSc0QxTK5aAnumk/+9wf0IbOetws=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=n/wCXnrPoWuBzw34SaCMR/MMVLtNt5ex+y5B+3gzwlFc4lRgCSLPTF++G4gs7ZS3v
	 so1tTHjUaN/OntkgkYis/0xLSafuJCnjimITE4wn3+gu28KqN4bsCctddRcEIpHHB5
	 e7bdaU2uUyLQSLaRozWVeKPZ1Yfteq4MONl/Yf+U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 33458F8060C; Tue,  1 Dec 2026 13:05:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5B31DF8061D;
	Tue,  1 Dec 2026 13:05:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 40278F805EE; Tue,  1 Dec 2026 13:05:22 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796126721;
	b=r7F+5WiXf3gO5yPtFuTRF4JauIapW9D8VWjcdcHsGX/6dm/bD3WCS3ezShqr7kVIaerE
	 20fxFME7ztbEPBX/OWLPr5j7UcWu55awinRb+VV0Tmd/Slt2s8l1nyfbCEvCuD7OEQ/FJ
	 AddpN+44oviAxLKSuh52Ko0JySvsaSzQbW5PVR4568LiCGQC4VBTBfNvXIZLs/e70sx36
	 r8TKMCZA+Z/HNZAPWg7WOLtxE5+1luWRzQfKglR/heDCY78n82YrofGkiZdTAqYNHIT9a
	 w4/1qd50XPUH64DDxB/3OdOocpDKT2u3pDVpeAAo0orFlFxVWeKF0QiJz7C7o53X8hA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796126721;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=Mw3pYiCrTjmZjejXSc0QxTK5aAnumk/+9wf0IbOetws=;
	b=J2caJcdX/+d31XsccEPDENYx+RCk67GRH7bWUUpHfD/gBe5msrqWzl5DKuXDmQCB2SWv
	 o5JEQ7WmDWXoxWhO7QzsGaf++tyQRDHC+oviQKsCPS79ZDOKZx8gE5hUAoJmVeo3zInfh
	 UmqJFBp+soMBljBigh7uWimYM0d4/eaa7z8xl63ESFxkpIA1Ar+dJcnPU4yeaye5oGLbP
	 DvVrE5C4OI3nNy8ZEWmjwa28NeYGfaBNYMJB/5QOsUQQhKnHYjGYBfR3gRbyyXiIEO0g8
	 HDvY0TBa3cV22aLHdOJdaF8aGnx3AX+WwmiPAhKxX8HrBgjCuXRAW3w6IoSKvFSNo4g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="l/GCsIhQ";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5DF95F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:05:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5DF95F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=l/GCsIhQ
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A93E624D5;
	Tue,  1 Dec 2026 12:05:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E701F000C1;
	Tue,  1 Dec 2026 12:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126718;
	bh=oRmT3s+9/hIQG5hkCM3GwFvQNXB40lUmvqMOIksAK7o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l/GCsIhQjSSov1nevlFMY/wnkcp/uvpI8teCNTrBC7cXC/k9eQYwajz+O1E6DJ/Qp
	 gu7Fm5x1+swHDDfKlUzs0Lmb0cX80Mmn4dcFBXRW+WZJI0RcV/Lbdlry5XWlHZ39lo
	 +nSb6QuCWzWblq8Ys6B/J2lAXZ/AWxEu6YeppWgjvy/Az/ZeQB2Evs6hBlOUfF0IBR
	 MrNtr+q+zBTc/5LpHiXC5J5Y3al9BzEyrnhEw75d0FrKVnHPz+TA5BtE3E69xj7QBq
	 L70umrsrEOr90b4Ao05B/uJnJxjT0tXkc2Ihvm31yPntAxDL73T35/ICryIzFNMRAY
	 AzwWAx2VdaCFg==
From: Mark Brown <broonie@kernel.org>
To: npoojith@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, pierre-louis.bossart@linux.dev,
 yung-chuan.liao@linux.intel.com, Basavaraj.Hiregoudar@amd.com,
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Richard.Gong@amd.com,
 Vijendar.Mukunda@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, Poojitha N <Poojitha.N@amd.com>
In-Reply-To: <20261130152104.3803413-1-npoojith@amd.com>
References: <20261130152104.3803413-1-npoojith@amd.com>
Subject: Re: [PATCH] ASoC: amd: acp: add RT766 SoundWire machine entries
 for ACP7.F
Message-Id: <179606381693.253439.12684551687168410341.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:36:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Mw3pYiCrTjmZjejXSc0QxTK5aAnumk/+9wf0IbOetws=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tv9MMzQtkjAqi10eGrvt/4FMr/Ck1Se/LRE+0JL23
 mEC9/umjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyklJGR4VV84IsNe1MqLV+u
 etxsLnf0yN8fNgJFeazPbZpnRkhfE2dkWPZJfp6+RL6Gp8H/GdIuf1kLb26tyeU8eXwDU2Nmjqs
 CJwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: FZFOI7UHC5HWRI37HULWWOOTXF5W4VMJ
X-Message-ID-Hash: FZFOI7UHC5HWRI37HULWWOOTXF5W4VMJ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FZFOI7UHC5HWRI37HULWWOOTXF5W4VMJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Mon, 30 Nov 2026 20:49:42 +0530, npoojith@amd.com wrote:
> ASoC: amd: acp: add RT766 SoundWire machine entries for ACP7.F

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: acp: add RT766 SoundWire machine entries for ACP7.F
      https://git.kernel.org/broonie/sound/c/c292fb07f795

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

