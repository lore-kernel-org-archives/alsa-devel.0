Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AF1606A31C
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GGhURaLj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7KQHZ7w
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 52AA9601F6;
	Mon, 30 Nov 2026 13:00:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 52AA9601F6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796040051;
	bh=+pRL1nMauycPojAHWNnN1yp+F9pFxefM57uxa//woSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GGhURaLj12PL+oJB/3Lm3obdwx/UJNgrSEgl0/o5LxWCf6jK1ec3F9PfVJVg7R6+2
	 XqOpLlMX0THUQHdIp50S/ct+gZtFE1+EyK/oYh2xNhqlzd5RUBwLG19FmTugNh2hEJ
	 AP6qNR1ZgiKmfpioLEQ/De2rI/2OBbZ7trKD3j3U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D52A6F805FE; Mon, 30 Nov 2026 13:00:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 35F0AF805EF;
	Mon, 30 Nov 2026 13:00:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EDC1BF8026A; Mon, 30 Nov 2026 13:00:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796040009;
	b=XRsmRNUR7wooGp4s+oov+T1fNwp0EWmYgeZFNeiDXOzSkVBUi6hTg+ALtn03D/S4d3+C
	 zz5sjQVLLoy8pzI99FISKifuvGZZnDMdi5cTZBc1PU3MN709UWNuJ+XSYuklNXsNP4iBP
	 q7TAnlvTfmBbpQdWGal46VRjrpY4YWoBbgHDpOUJBG5772CvJ24TK/4Oo41QvZYt+bfA2
	 q2AUsdTYY6j78Rm0tfY9+2inaCO+SqfzrFTsC9Q2sjjzaxrlnYmYN5GYCwwSmMTbuL3EV
	 KDOIpPKsgteGju5cy/KHvLkq7IL4MD6aGV8WI8uaa/dknLDCa/cqW0oyXWVApyBqk4w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796040009;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=+pRL1nMauycPojAHWNnN1yp+F9pFxefM57uxa//woSI=;
	b=gLm0PaB2nOs4ZHqnOKceMXI/HQbihWhKklq7U9vq58Xbvku3Jt5k3MbxihG16ClHZW/U
	 TZf2F1v3iZ5gNYjCnwjsuKGCBKv4obfEjhbHPnZPNqaodMWjzdGydvrqgFK1iOpiiRKAi
	 aD+GsurBCtdpGkIKP+HpxuLSc3wNoHlbPyhx0SXuNlfMkLsRvOcvpfO1niUoDieLWMGiR
	 rs2lPBhh91M1APECq8ziykLXZkkLIuCfEyAPL/51hT726Ehm4Nx7fI0dhiyLuiQXNUvzI
	 jiyrFzf84bA6WnGEB9O+vVFImg7OO4yFzc1E3S8p5hnrj9g4Gpp9Gm8CKwm86cg9qbw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=P7KQHZ7w;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A8F92F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 13:00:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A8F92F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=P7KQHZ7w
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4677661F66;
	Mon, 30 Nov 2026 12:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9B51F0093B;
	Mon, 30 Nov 2026 12:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040005;
	bh=3mZSozCv9/KXiX+i6GqAQd41DzWA6XIGrmre96hOIls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P7KQHZ7wJBO52g/IfQ3aIkuAbHlvPpaEXg30VoMf6v5+zAsgk/7YchFUS9Hd1CrJr
	 MUfB2QI4+fk0/tFqrPOxQLj35NDXO0qX9Rj0nvJo/AX83MhwQuzzyPrlGNmgFK2gsm
	 ISdqjIOZtxZ1QjhtKcLexEKwXVGg72XkkebipptagWPN2rGvtP3/jnUqD7PxiHrmoh
	 64la++mvar+wQpDsXAFCIA3zQH4rDBLR3FZWMsAAoVe6Zb1a7V0op5mWFvpUryb0TF
	 pTQivLjs+8Psg2keUhsT+Uq4AdctDsYp6cLNrSFDMGPe2GNGt2QhDiigu4DwxFJsFq
	 ubjWbdReBHKAw==
Date: Mon, 30 Nov 2026 12:00:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH 0/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Message-ID: <b7bb3623-147c-4011-a358-a6c4f101abdb@sirena.org.uk>
References: <20261130081210.40316-1-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7r4BySQticsdB6GM"
Content-Disposition: inline
In-Reply-To: <20261130081210.40316-1-qianghua.wang@senarytech.com>
X-Cookie: The Moral Majority is neither.
Message-ID-Hash: AAXPCITCALCCWLZXZ2KSLNKKJ4Z337HP
X-Message-ID-Hash: AAXPCITCALCCWLZXZ2KSLNKKJ4Z337HP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AAXPCITCALCCWLZXZ2KSLNKKJ4Z337HP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--7r4BySQticsdB6GM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 04:12:09PM +0800, Qianghua Wang wrote:
> To: Mark Brown <broonie@kernel.org>
> Cc: linux-sound@vger.kernel.org,
>     alsa-devel@alsa-project.org,
>     Liam Girdwood <lgirdwood@gmail.com>,
>     Jaroslav Kysela <perex@perex.cz>,
>     Takashi Iwai <tiwai@suse.com>,
>     Cezary Rojewski <cezary.rojewski@intel.com>,
>     Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
>     Bard Liao <yung-chuan.liao@linux.intel.com>,
>     Kai Vehmanen <kai.vehmanen@linux.intel.com>,
>     Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
>     bo liu <bo.liu@senarytech.com>
>=20
> This patch adds kernel support for the Senary SN6220/SN6224 family
> (SN622x) on Intel SOF + SoundWire platforms.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--7r4BySQticsdB6GM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNZUAACgkQJNaLcl1U
h9CEKwgAg0psy4ZXZExW+J1XizHYK5fIV7LoeliQTQU6gXIo0B7CBjvnhwcfXyfk
hvW3dxucYl67zLdBkDmhyezVCrGVhuvhHLzScLz2jagz85KTMF96pCDR/80ZOoox
1o6L4n8fdyWHzbxlSJ8JR7xz2JMQs+Zgz/wh2JbbUv+tZbk57xmWjT6Oe1/p1WlP
/lqDReEIXwZTZIgUDM/yI39CWofpnXH3+fyLMItjZqYv2obGiqld3QHPLfQU4vjQ
dQpGz7v6YcKytQelXuS6KByM66TNe1yhqNBQTATNy70DVHwB1PfTRzUvNH5zJV9C
kPUxMpxDao0X9jclaSdeX1yf7dmccw==
=bCv5
-----END PGP SIGNATURE-----

--7r4BySQticsdB6GM--
