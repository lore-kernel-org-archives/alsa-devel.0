Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA75606A32C
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mChf0CkU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMc+hJ2X
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4A55B6031A;
	Thu,  3 Dec 2026 14:23:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4A55B6031A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796304201;
	bh=KYmRij0vn5JLxSydINWgmweXNU+skt250QwUsJ7TmLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mChf0CkULv2gQLS2/c3/umFjGHG+AXZDRHcKOTDCcCdfoTbBYwr5UWo0/jhaH6RFy
	 UDqH06Ms7kP13c6Lthta1RxTzvtfbFAhXLJuyDk6LeIIlbX19Z2sz8gbabOnQBSxT2
	 VCuga7q+oIfhqSTU8NOUUW+maG8PoB+YsZ+1QbGw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7A068F805FD; Thu,  3 Dec 2026 14:22:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EE161F805FB;
	Thu,  3 Dec 2026 14:22:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B2DAFF80552; Thu,  3 Dec 2026 14:22:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796304160;
	b=REmG9RsN+lo1Sf3RIKMt+AQqC1a3f2n/y989iqhWnue75wP9ICceJHvbPdzt6+iLDfek
	 +5ybk4oJWwmsLfqVzZf1wUkyfT7SOGJiyJNgBmeI5UIOEECGGHXjxQIXUvZOOHjaRXus1
	 UmPFesSa0RZSV+Y5FTK0oDaJ1EJNOkGm/RgGK3XOqWU9jy+NYnWgU9Fw5wrJ4ePbrvPzr
	 bDDVZScR/t9issm8GCKheG5z50m869V9vM4DYbosixMynLAdjSEb3fotO15AMIO817A+m
	 fMres6Wg/t11cgeD0NZWIBEV6KSq+bn9tbbL+BDB4UI0Cur+AXa4BsnW/zhi5VMyGjQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796304160;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=KYmRij0vn5JLxSydINWgmweXNU+skt250QwUsJ7TmLU=;
	b=Rdqlhf6WSl/eM/8j10MwoDCnnxnbng4FQnk90wDf2E3GuE2pkrfru76tMPXjw7xeYt+H
	 MehbtFhz64mMsTpMWIR/vxlZ+s4ufb2CFP62EP6prFObwZqSImYIESmrMGAh2ofRGjTfi
	 gt3JJvINRXX0tR6mXZVoKh3Ils1o1oDOUpNvDBX+AbMkycwF2kXqDw70RkqDLBwxIY2Nh
	 hAdbUeCWg2KG9xDB8kdmfEK564p/4K+3dCH8U1pbSHpctjANIkxLVI2swcGNBRIXva6qG
	 t9dODM3JeYvHWZvePQZ+GH0qfDCjr/U/loAzHZYI5HmVsAomO/lb5+nqD/T2uG4AgvQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kMc+hJ2X;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CFD28F80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 14:22:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CFD28F80217
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kMc+hJ2X
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B052E43FAC;
	Thu,  3 Dec 2026 13:22:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA6B1F000C1;
	Thu,  3 Dec 2026 13:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304155;
	bh=KYmRij0vn5JLxSydINWgmweXNU+skt250QwUsJ7TmLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kMc+hJ2Xo2byhWF6xoZy5OniFQgdmtgXbqx+DN2Vhgkciv2tYFbm1v7IaujgI8owS
	 RihbdtNP4kAHA4is09H3VBp5BKfoVhONJcBhOLWSXFLlpoHK7xA0SHZhwg6wDwW/PF
	 ECpsVE5GqWA8g79YPuCMgKXVzSME1LUBMoQ66OGzPhW4Cl5hBM2qfJHfneoGobsTjI
	 e7Wif2OZPRaotPrMo/r0rcL9NLgavrX5x+RmhOUmFA84QjaA4In25WPW9SraeevIBR
	 2cNQ5vOtl/O5beMQXto3naIB+2z7d4j5tUZYIBttCjM2UjIRfroWjYz6U0iUFNmt10
	 ptLrR3i9XMX5w==
Date: Thu, 3 Dec 2026 13:22:30 +0000
From: Mark Brown <broonie@kernel.org>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: qianghua.wang@senarytech.com, linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org, 'Liam Girdwood' <lgirdwood@gmail.com>,
	'Jaroslav Kysela' <perex@perex.cz>, 'Takashi Iwai' <tiwai@suse.com>,
	'Cezary Rojewski' <cezary.rojewski@intel.com>,
	'Peter Ujfalusi' <peter.ujfalusi@linux.intel.com>,
	'Kai Vehmanen' <kai.vehmanen@linux.intel.com>,
	'bo liu' <bo.liu@senarytech.com>
Subject: Re: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire
 codec support
Message-ID: <bcf1efde-187c-4bf0-98bf-0dbf47ab7cfe@sirena.org.uk>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
 <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
 <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
 <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FsmO9lTDILPVa/Q6"
Content-Disposition: inline
In-Reply-To: <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
X-Cookie: Great minds run in great circles.
Message-ID-Hash: UC3OEZNYILZDNZUNEKSIT4YQAMIB4GSD
X-Message-ID-Hash: UC3OEZNYILZDNZUNEKSIT4YQAMIB4GSD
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UC3OEZNYILZDNZUNEKSIT4YQAMIB4GSD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--FsmO9lTDILPVa/Q6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 01:35:28PM +0100, Pierre-Louis Bossart wrote:

> My preference as a reviewer is to focus on what's different between
> drivers or specific to a given hardware version, rather than scroll down
> pages after pages of identical stuff. It's boring and difficult to review.
> I don't view the extraction of common parts as a major risk for the
> existing SN624 but it's not zero-risk either - every refactoring can
> lead to mistakes.

> Mark, what would you recommend?

I would tend to prefer to factor the code out of the existing driver
then add the new devices rather than add the new devices and then merge
- as you say it's more code to review, and if there's two separate
copies with potentially unintended differences there's always a chance
for things to go wrong in the process of deduplicating.

--FsmO9lTDILPVa/Q6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRbRYACgkQJNaLcl1U
h9Bfxgf9HUeQjTFjYHAdFzQgfz2rF5r4xbozq5DvXsyTLVcnSS7NDWLObLnoYKK/
2xRUCZmWgGeS+bSrI90DyEn+cpXC8Fzi0OMIko97WBjx6BZYczr1uheTe8IBlwwh
LXwXkbZJHYRDIJShBj2Zb0DwJUvi6p8gl7gl19fpKbGqZ2c81sSgGq0mOig80pk1
szvR7QIvJ5F/IoZoTuq5QGinvAd04DrYk709RQNu4JOwhXUojeISjhPTmnSs+daL
jtiq69LVO2VYM+G//hxp2l8r0RGJskN5szynAOTzFDuOw191n2Ur/7uHAktm8Tam
71K+jnMnAuZoz9NMr6iVfaXMdkCyMg==
=vl9D
-----END PGP SIGNATURE-----

--FsmO9lTDILPVa/Q6--
