Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEB9606A693
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fOifg44L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSYCZ9hW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6CE6360201;
	Mon, 28 Dec 2026 15:55:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6CE6360201
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798469719;
	bh=7QQ8HgtzGvrn1i+JEjBraES1KHL6jBaGcdvPXBwRzsU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fOifg44LewWGxkruY24iGfy0cUanVf4hAWQbAAaVDx6sO5GT9LkYnuRro9v69Cd/p
	 FL1bNeJ9uJl9Jm3/EtAZnvP3lAcFXtoEyCFFabe9VuhiUQy6vdzhjVaojXjHv6LRoC
	 9Xat+7ZIIRm2AlQfXvlyTizsuijCGDYu2GvQ8nRU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAA3FF805FC; Mon, 28 Dec 2026 15:54:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 75B98F805FD;
	Mon, 28 Dec 2026 15:54:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8A94AF80538; Mon, 28 Dec 2026 15:54:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798469674;
	b=G0BA+mJzu5LoE7V4eOmB90RxdK9F5NWHkbCPl8z/WTI87dZEErBpmEGbkdKmMglbUsqm
	 V7gVV8rK+kp5gmQM+UxnXp5Frf0Rhn0ZYMiDQNrvOwDe+RYLJmeohIFfBwVDJEKMTGyiJ
	 iy6/PQNInHJAuYpiVVDGbDNVpIEBlUrLEQB5GUe+SYFyZpzRrKA7CR/uon0JZK8V4OYcq
	 vHexwNYFAHGEw3UukI1jyrI2qcFTXxO5ZJi5QxnUpz36Mu7sn3LPxO9RipkHfuMwVzGCI
	 wnztNulq/WZpS2+t3vTWlXEpU+p7Pb73BT3PiVdHsHurQVa8c4gOJPPHFD0JFCRxynw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798469674;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=7QQ8HgtzGvrn1i+JEjBraES1KHL6jBaGcdvPXBwRzsU=;
	b=RscknCoksS3kNJjZZyL3c1YFfkjVtHzPVNYJM2TkL8CQSs1jdMz+5NiOeR7WxN6ohpnb
	 OsAg2iJN3yzU5+tQnTslS/5KUvjoHYtRMF3ZcvsDwen25l5PUiSL0aMTo5cO5+Dbby8s3
	 FXNu/JikHDVvp2h9pzgMikycY29qxSkC0w864+D1cmhWoRiGZnUXzs5INZOGdHiV5ZOLt
	 EZhMkZg989v69clZltc9/ifm8KIEn0956ga9ZzyLXDS9cHId0obRV6QS+mDOXxkFOGNac
	 uHBWQYeadvQLpZL7v8DVlUA/Ab/p+jbHvJ4ET5hVSBjCsZwpBPDjar/H8HCneix4q9Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gSYCZ9hW;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DBC17F8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 15:54:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DBC17F8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gSYCZ9hW
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C0D7400AA;
	Mon, 28 Dec 2026 14:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE121F000D9;
	Mon, 28 Dec 2026 14:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469671;
	bh=x3TijnQ4vdjEitICAtHkWBOUsayUM6uWKddUxvV5944=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gSYCZ9hWNhLplGeyO6Q2yUC/oBj9U8ND1Hap8thj7IB2XSQ7tNd4ZH+USioA8Yt/t
	 iqt9sm39Vfnr96vJ9qm3R/JyTWcyWKGaaSMb3X3wIzCSRHjKgSeO/gnJs7fXKOp3mC
	 TUh+/9VVb0KXdKt3M6rFBsstfOz9xrnsMP0Cg/u5fnexzgcAoIbMYbzpBUATYhG3Hf
	 iDKkp9ZiHEmx/nA/0eoKC89H2QtQ2e0lKDmJftVYp7JGZokCXjQqvdIfRZewfBHlJH
	 PM26CstQbWJe3OWqXTBBbUePJCinKdD3aTqlP0Ir/K8E3cnk0tn3cduQDVYC9EU3Sv
	 PwAL5nrCyVPGQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 3FED14294092; Mon, 28 Dec 2026 14:54:28 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:54:28 +0000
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
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="T7motQwovnfufnVv"
Content-Disposition: inline
In-Reply-To: <03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.
Message-ID-Hash: RIZFEYC3BYVHKKKZJAJWTZKPHGNHGZVV
X-Message-ID-Hash: RIZFEYC3BYVHKKKZJAJWTZKPHGNHGZVV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/RIZFEYC3BYVHKKKZJAJWTZKPHGNHGZVV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--T7motQwovnfufnVv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:29:38PM +0800, River Zhou wrote:
> This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
> (TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
> work rebased onto Linux 7.3.11; each patch is intended to be reviewed
> independently by the subsystem maintainers.

Also patches 10 and later appear to be missing.

--T7motQwovnfufnVv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ4JAAKCRAv73Ows9A4
ifFXAQC7WC0CbfutBVZ+OXEx0UZtc8HF87Sv5z3cVPa9ne2EsQEA8eQMA8OHVlY4
WxdFuR/ns7WshSfs1BBfpjI7cfT9aAU=
=bigu
-----END PGP SIGNATURE-----

--T7motQwovnfufnVv--
