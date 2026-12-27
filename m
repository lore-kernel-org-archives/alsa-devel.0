Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F949606A31F
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=D0G3ZTKZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeEdCXr9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 710356020D;
	Tue, 29 Dec 2026 00:06:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 710356020D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798499189;
	bh=2WLXNkZe/21C6CxYcXUru8Dbv7PtTlero/LVzeHDLrM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=D0G3ZTKZ3xNfeTHwLPjdDUpJXdkL0pWDJEc+JvBFdbaRweekCv1Hu2T6+MeayF6uR
	 WfxpKcuBcb7dGb20TdR59uPg1E8hbutEqicrigUbgsXYCocPBexu1PkljuF2trL0Ej
	 m+I03GZPHVhjfcAqSVdJnRnMf8nJxI8FvfFS9ieo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7EC39F805FB; Tue, 29 Dec 2026 00:05:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id F25D8F805FB;
	Tue, 29 Dec 2026 00:05:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E100AF805B5; Tue, 29 Dec 2026 00:05:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798499147;
	b=J74xXZB1PwadTYeBpX2vzeoXXDW48dfIpMRJnG7GKL/efJQHGL+jj9nQl+UqohkypiYf
	 3n0KrfkmxqksR5q3/iBV7rvRAAyct8iJsQA7eGLlPT/71fdrDphVZl6EVqVBTJkoxXIpy
	 TCMgU0vbTLZFF2x+5CDrVp1EWrHcT+XDvThhQAFRixlUXKU9zSxdN9p266VOS0hSO2G2k
	 BRekHGRJDD1pG0BVhXUCkGrGfqT9BqR/KOinFcJsLwNuNbi/Z7mXkAX/3utGHlmeMZ5Th
	 sKvMwew36uI7gT88nUpLug9DmZcWkEj3Yny6rqC3Ln2/OSHVt2sMvosUOFbamv9+flA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798499147;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=2WLXNkZe/21C6CxYcXUru8Dbv7PtTlero/LVzeHDLrM=;
	b=YdmUAgD1c4JgSWwjDUGBPozXp+8ihRzLbwe7h+FfUALCGYbrGsqD5X0Bzwwo7EpnidnA
	 bn2cnQNuAgVSoAsdOe6NoIWW8SMiECHGw7yBgZLOukbHSYJpZ2lHv5I+1KGjqo3eOy4V+
	 FnOsCsuLTLa5NxH9QX7NP5LpNz3wQf76EX6ErSWi8nalsc/Ipvf8BKJCMbmkozq9VKc0m
	 ZH9hX4qmi90IabaCKzpkEH1UdvQBdnqD1o4QGI2y0d99ONfrrGbUJX8pUzGxx7tAWphV3
	 zXRzoUJSCf4HNYPnuRmQUMRlnZW/H+S8tGjoGm8TRPCW3ZDzPOWCvx67S9fcwZfnl1g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WeEdCXr9;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 26A80F80095;
	Tue, 29 Dec 2026 00:05:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 26A80F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WeEdCXr9
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B0D5E4072D;
	Mon, 28 Dec 2026 23:05:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A1F1F000DB;
	Mon, 28 Dec 2026 23:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499141;
	bh=WEpkhDPZB//+SZK8hJgtuI6YHA9YxwYpCEi8nrjNkkw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WeEdCXr9EiMiswC3ZDx/ooYVkIQdhBu9a2rrKt5Vg2T6H0/wQZoJZWthyrO28T/mX
	 8XKgmynMQZmc9fs56tJykW41YIOVYXDr2E/gUMjQaTN3EwX511GAXxZ3hqRQV8NN7V
	 rp35bHjUaeto3LV8bxy33sUZbysDWG9ylFVSYrwtQme9QeTvMXygw06ND/D7EgBS3X
	 NKvd2NhEVLx6kvx8qFHdEyinMoMRTV5JrLik4NNzdUr3hSJFh+uhXWF7D/9ShHITLy
	 XDxWIJeZ8vXfkhE8owAIyJqP+Sd13XtZ+QvEqxSla+NiMD1bMtgGPzfD9/h1aITb64
	 9aqu66UsL9dIA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C58334363644;
	Mon, 28 Dec 2026 23:05:39 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261218140359.828020-1-sravisar@amd.com>
References: <20261218140359.828020-1-sravisar@amd.com>
Subject: Re: [PATCH v3 0/2] ASoC: amd: add RT721 SoundWire support
Message-Id: <179833448151.962067.8847460162952602763.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:21:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1405; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2WLXNkZe/21C6CxYcXUru8Dbv7PtTlero/LVzeHDLrM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXjvvis5QZtzrcP3xV5ubWWLvdz4UvriZr6w2c9FMn
 y5fp3a5jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk+E5GhnNeW2ZzpLJdO5tx
 zuNI7ic/rxWv+38tWpB4+ce3yp9GHe8Y/spuWrilrdHEvehUelttbVDIxStRgVL1PHn8O7ZP4At
 q4AYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: YSS5J7OFXPHA7W2P7HZEKKLNIMS6K25S
X-Message-ID-Hash: YSS5J7OFXPHA7W2P7HZEKKLNIMS6K25S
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YSS5J7OFXPHA7W2P7HZEKKLNIMS6K25S/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Fri, 18 Dec 2026 19:33:45 +0530, sravisar@amd.com wrote:
> ASoC: amd: add RT721 SoundWire support
> 
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> This series adds RT721 SDCA codec support for AMD ACP SoundWire
> machine drivers.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: amd: acp63: add RT721 SoundWire machine
      https://git.kernel.org/broonie/sound/c/6483628c47a7
[2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF SoundWire machine
      https://git.kernel.org/broonie/sound/c/ae7e279ebf0d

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

