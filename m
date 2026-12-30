Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCCF606A683
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CiiXXjZ7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwFw2EZ6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7FBB1601FE;
	Wed, 30 Dec 2026 13:00:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7FBB1601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798632028;
	bh=3InYiuIL+RP7NC3tVvX9qpuBXFk0W05H9wOD0KkctFM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CiiXXjZ7D31axnitW/sBfiu4Qw+QpMGGByJzdjnsQ0gXhMfzvJl1knbkypaN1P095
	 2vxOXJM2Moy2R4hx30fKtK1PC85QfFvM6KTFOyO/RNolcjkE3pweZa3jz2BrBx63Ee
	 TIqOTyd+/V806BCLh02Q7fJKpcFDpqbrcv0xuFtk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 894A1F80604; Wed, 30 Dec 2026 12:59:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4C7E2F805FC;
	Wed, 30 Dec 2026 12:59:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B2DF7F80571; Wed, 30 Dec 2026 12:59:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798631994;
	b=GBgyZI3Jim+FMisjPRY09I/d4YUYj1WpkRbAKGEAzK2jn9mtT21PJ+BrPBdkuqVe2ojW
	 K6FpAsfz9sCqYMLi9Uj1hjZF+gw8xceajNWdF20VPyX5c1LOfXgcmBSsISvj8ueRfH31E
	 xdGQGGFIb/yB06uAzEGxsu9ST78TyDY5jK9oJHK/NK49mzQHvYxusjmNT+gxB7ToA4a8l
	 IHf1WZjGTJh21COXUp5AOPzH9R8uTlrnPuQbiJlmbcUXp1AmruSqeqP0hKHPtV9VMN/ss
	 XmJS3S4+NELW78R5KZNIIk/zv+HxxTxvDtijgdEs/EuCr9qkZC1JurTt5hLCeovRThw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798631994;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=3InYiuIL+RP7NC3tVvX9qpuBXFk0W05H9wOD0KkctFM=;
	b=cFtj+C2RyzoCQcCghOSOE/tkJxlKsbgn80j3fKwV5wXTbwHxJ/eT5oauiAh+MVhfiG4X
	 5ALznyTFVu2ekybWB9Yg2a3o2W1L5SMk5KdjBLEJA1b6ah6zxYBm6dSVFCh+1c9daGCym
	 /FQG8HYUSBWSISTIo+XcKdpV4bRE409UzYEar3sX4brVIXQ+cmjtb2tNCT9u4q10v9AyG
	 okHic8z8foSS1WvB51gQ+Pzan4cx3dxd0RBdzcG0pSqpxiGgf4UHr5w5KzIFWy/AbszpA
	 rSC0MhqrTaTEWcSvNzdmC+7I0o/PVd7Eo1oL0Kiohc30lKGz3qH0QXisjGQYthzCDtg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FwFw2EZ6;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EA5C1F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 12:59:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EA5C1F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FwFw2EZ6
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6108F41181;
	Wed, 30 Dec 2026 11:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211A31F000DA;
	Wed, 30 Dec 2026 11:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631989;
	bh=A0Gg1BQ9zcm9/oDwK5nw+56OyzzlBR06W2A4E2uc29w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwFw2EZ6XAMBhiubwUHKrtYINmtYbT67/q8yBieUzjAS2SW35L2vmAjvnmCCcRtxq
	 2pDrvLc29qSFySjAhRl/qnfVCRly0XD+d2nDawzh+YLqBCvycfX+5ry3uIqxqzKo9V
	 p4Z3/Fce/ZgbTuRxPDkuXEKhZ8hxgG4ZRnD5OUwxeSevh4ZEusyfrm/PazU0MkcOXw
	 CfFTwYy0rqcAOG2w2QbsrVrln4DgunGIrkbmcELHPOEbXC4Sw+Z02NzTk6i9dG2qyM
	 50l0ELlpMDhx0M1JQzfb1sWQS32FRIiYFuMq8euImUC1QQuxvRva2aawxsk8Ta8yt0
	 cmaTmO/Kx58Eg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id CEAC84383F0E; Wed, 30 Dec 2026 11:59:46 +0000 (GMT)
Date: Wed, 30 Dec 2026 11:59:46 +0000
From: Mark Brown <broonie@kernel.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, i@seaslug.moe,
	j@metarealtyinc.ca, gregkh@linuxfoundation.org, arpith99@gmail.com,
	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Message-ID: <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
References: <179861959953.8848.1038507440272515679@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="CH8skK85LSegnGmv"
Content-Disposition: inline
In-Reply-To: <179861959953.8848.1038507440272515679@163.com>
X-Cookie: Phasers locked on target, Captain.
Message-ID-Hash: 7LJNPJZPASSFVXOVU7GO65JTE7HEO2G3
X-Message-ID-Hash: 7LJNPJZPASSFVXOVU7GO65JTE7HEO2G3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7LJNPJZPASSFVXOVU7GO65JTE7HEO2G3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--CH8skK85LSegnGmv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 04:33:19PM +0800, River Zhou wrote:
> This is v4 of the qcom-only audio series. The v3 2/2 patch that capped
> SM8250 playback to 48 kHz in sm8250_snd_startup() is withdrawn: review
> found that it affects every sm8250 machine driver board and backend link,
> uses the DPCM backend startup layer incorrectly, adds an unintended
> 44.1 kHz floor, and races with hw_constraints. That Y700-specific limit
> needs a board-specific or CS35L45-level design.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--CH8skK85LSegnGmv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazTyMgAKCRAv73Ows9A4
iQ3CAP49qBU2D1I6+M01ORPEqIEYyEvjnBN6duWVpOZfj8v1kgD/aQh0f3kXT7Ds
QZyuTXIypUcIyss2uHL++mw1rXIkJgU=
=b4bk
-----END PGP SIGNATURE-----

--CH8skK85LSegnGmv--
