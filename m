Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4564606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kQeOqnon;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqeHjwgX
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4CFDD60232;
	Mon,  7 Dec 2026 13:56:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4CFDD60232
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796648182;
	bh=IE3uKhaq2FlMTZSTbwCWUFGvHEODuKI3ZxTzkK9YVok=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=kQeOqnonkUxiSxr4FHKoFKHtEIGKfgiq+vkXCdXUNpQmO7dKqmvtV3eNK6UByJijf
	 os0TWYMDGHF+kFlRZqsjKdQR/egBfE1cH6UGO1c5lgiqOWJHlXWEOoPm7hnFxYvN4u
	 2DWdR7DTTwE13YHL9siZ8VyuRmNMeAvr01AO4U2o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1DF62F80603; Mon,  7 Dec 2026 13:55:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7F8CEF805F8;
	Mon,  7 Dec 2026 13:55:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 91B81F805A8; Mon,  7 Dec 2026 13:55:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796648136;
	b=H0wMy2PPRzU+79OkgIeAxw4PfHoHjYBKr5HBGQDZ5gCR90YNfamPYn40OqD51obgTWv3
	 SWk723D4jwtjUgBxznsozimHtOWaW0Z84c9HA4t6Rt2mbJM3y7jWJIr/hjsfGOsifUXdP
	 z0E+mAIRfXKwWVsjxJS+Cd3jXct0hn6agRim+ZtaxUR5XDOb2qfgMjNwoNJdujO4APxwN
	 VxHURyNIhEsQ6x3nnJwdv1D+9k6jTa1f5ZuMjDFm7lkkmZw4pESDXqtGaTYBs1rEqrkv4
	 Av5/93FJ+6bICfeox3rPu6inv8FmUSIAhJHRXdk59UEb4XYjsgq6n4IS+FcGYeCbfaw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796648136;
	h=DKIM-Signature:From:To:Subject:Message-Id:Date:MIME-Version;
	bh=IE3uKhaq2FlMTZSTbwCWUFGvHEODuKI3ZxTzkK9YVok=;
	b=bWmIAqMFH0tAh7vm53DojhR6JJq/BDlNNSWuewVjZU5TZwm9OouFGSic2FYSYnyY9xd0
	 WoSDbSLVWbbF7+JHpUYg1ZCsFoDAN6tDshsSyWv455OqW6CYsCqpCl5D9rG5gUt/8eEbe
	 ZTORbIrfKfsHh557wMPwhTvVLq5jMwFi81u60SsB2WSRirLymp4GptXwoKneDzjpMQf/D
	 fEXz5lB6uHygR10SEvUX/V8aYrv/NRX/7vQH/ar014TDW9dJG0O/2VBKt7E7MCO8/IDyv
	 Tw/NTU5S1U/VdeWv+IDS2OPqVTC/0dBXgFYiKauQCrXUFDz8FvaxLvz9ednrA9+bs/A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CqeHjwgX;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7AA30F800E4
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 13:55:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7AA30F800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CqeHjwgX
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49437620DF;
	Mon,  7 Dec 2026 12:55:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC451F00936;
	Mon,  7 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648132;
	bh=0SU1QNWuWAMAHVzBH0C6DzvFmzpwgx2XBOlITJTlMdQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CqeHjwgXHEuidTsB4ni8O+dd/BCqBe51A10YswqDB4lEWceNX9xUpFPBBTfFOSyUN
	 6PZkW2SNFfbgBTt/aH7OJ7rTZayiFfP8zmFP+nFcbZ14TDhaWD83zQ20gVMf8mPFjN
	 bJQLTyFWIJUQxnW35HE4pbN356FU+dLqGgx713oOGjp79ae9d/IcJeLYKDkKpULi0V
	 cZtYjaFF/csqqNGYOQohDiaBajhHbBfmFMpuoeosQjkftdUx5PiowTDtTvR2IiU3El
	 Is4nZf2EWLrpJ3+NjUWlsKBGudKWcbjx7ea9yjfTZIsQP+PXPPPayPQkT5RLDxcrem
	 54wap2K9KWjgg==
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wangweidong.a@awinic.com, perex@perex.cz,
 tiwai@suse.com, linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
Subject: Re: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker
 amplifier
Message-Id: <179640777102.164407.13557782868356909997.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:09:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980; i=broonie@kernel.org;
 h=from:subject:message-id; bh=IE3uKhaq2FlMTZSTbwCWUFGvHEODuKI3ZxTzkK9YVok=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1hzo/ifnO3VZR5m919x0gc8fp76Uk5226PmB/+Yh5
 ype/OVY2FHCwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJRL5g+KZkvpW7JPLYo5z0
 km9Cdc+XFpVs2WTiELt9w7rs/EctyowMG17/nTUv0cTxYubtjX6Fay2/epawPHgVZ5Fi5R1f6hr
 FCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 72IJM6TUV2XBDEBREDYQJM2NTUIBN6H6
X-Message-ID-Hash: 72IJM6TUV2XBDEBREDYQJM2NTUIBN6H6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/72IJM6TUV2XBDEBREDYQJM2NTUIBN6H6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Tue, 01 Dec 2026 14:03:08 +0800, Qianhui Xu wrote:
> ASoC: aw88461: add the Awinic AW88461 speaker amplifier
> 
> This adds support for the Awinic AW88461, a speaker amplifier of the
> AW88xxx family that is used as the speaker PA on Lenovo TB322FC (SM8750)
> tablets, where two instances drive the left and right speaker.
> 
> The part reports PID 0x2308 and is tuned from an ACF firmware image, so
> the existing AW88395 device library is reused for parsing and profile
> selection.  It differs from the other family members in two ways: it has
> no sample-level VCALB backup register, so the startup ramp is done by the
> driver itself, and it is always wired to a reset GPIO and always needs a
> firmware image, which is why the new compatible makes both properties
> mandatory in the binding.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
      https://git.kernel.org/broonie/sound/c/2f1e8c7f7cd3
[2/2] ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver
      https://git.kernel.org/broonie/sound/c/e316e097ee60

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

