Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6664B606A683
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=W8uD2lwh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hF/jzug2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C3322601F9;
	Mon, 28 Dec 2026 15:51:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C3322601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798469478;
	bh=oV2Pi3qWrjQxEjgxi/Gik/vzuBouaix6h68XkoEHnsk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=W8uD2lwhRVDHinKxkP9BHOgQoGytBBMQjipil6D38PG+DaP4bK0+ZVu4QyS94O/8K
	 gfuK8abth8LpwEmDIBQwbkv9PGRt78IINnqnD4BADjJ2V8VjdwDyVsc95qlRRoEOhO
	 icKskiHq5YKVdgLoU2MuY35OaC3WCPFhTntilMfQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65877F80602; Mon, 28 Dec 2026 15:50:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 06552F805FB;
	Mon, 28 Dec 2026 15:50:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 96AE9F80538; Mon, 28 Dec 2026 15:50:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798469439;
	b=L1H9uvIy8eH29Ag5AOSFQcEB8MkPbdoAisfony644UJNNMOV+Pm3509depUCxD79snmq
	 8LZn1TmhrJriTUIBV9z/8AxR2m1wiGhO7babtHjuDJY2y2jmKc/MaZuYnKJBkM8BpKMiA
	 yTGi6YDkvU6jGvZLyUKObZmQPRF29FYqxbACEU9SIhVcYYBUmTU/OmgWJZJ4RiV2X/VAh
	 uBk1zrnj7C0h+FORSPSSk30fXAknXXKo1/RuYsNOpnkjKNWjd5WkQHXUU/GTHCcC1UY9c
	 NQ+0pQCxCdMa1P4RK9bOQjJpiAO34wVWwONwgxG3o2H5gf78/UGWzj1lT1h1XQnaTiA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798469439;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=oV2Pi3qWrjQxEjgxi/Gik/vzuBouaix6h68XkoEHnsk=;
	b=j/gxwx9tShNe2slAlizYoAZLY9mu/uppLbOPR29FmAbZuwkbqhl1ChgpeEL9x0+/m/Vw
	 xjjOsv/iF8nknufPYeJ8ELZtjY3iPWnQpAQ5cVOBjQ1aJwrIEpbmOC0qw6VQ5wUoW8RBb
	 qBKSea6zfNR/stm848nOC2anET04ajKnc/+k4NTVjOzZS/6mvW0crXgn6ZMg81dG4KQlE
	 xEtRp+7UhoP4sPKr4c3y0ixpB22tn2qIEbRgcrDzovFOlTS0CHGyayPy0T1XcYdSne5ds
	 5VKe4ohUuQGmJkv/vAwR3x3Q9prkYtLezX71mgthoFXIAiUl+3EN1SMVsR1LdTG9LqA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="hF/jzug2";
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DFC45F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 15:50:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DFC45F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hF/jzug2
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D60743F5E;
	Mon, 28 Dec 2026 14:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE981F000D9;
	Mon, 28 Dec 2026 14:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469434;
	bh=8rm6yJ9cYeSZnCldowaDMRw7W2B7ovrpQI2DKEJfwto=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hF/jzug2iZbMF+UUZrC25N/9a63Xx6HNG8gXmxCIRMYlacoZTFIN2UvQJLqlxi9Pw
	 8n5jtoMojMX6wr+pUPmp02H2pL/tu4jWIEmzmmFx8IKAKyWWVISD3CIscgH7D9AjCT
	 sVKsTklaZ+Ng2GgAqWuuBGIbA4lyfWm+sC/wKUYMyl4slqUrmLTEhFQiSJ/0hYi3XF
	 tlsEZ8JVqrHvxa1a51p3etCYRoO0LUur4v5amrlozCwLTi830+7T3MymPhI4jLbipt
	 YCYXf+MTF5LSkTkKw44Jvi1k4a9EtPRtULz5Wri3aF912aWblumnpD2qfjWwrMCwG4
	 7fAgirHBMyo0Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 30204427A8E0; Mon, 28 Dec 2026 14:50:28 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:50:28 +0000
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
Message-ID: <61ec3b3d-5c74-4920-b5f9-986c9b6ab77f@sirena.org.uk>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="A6agx2hINB3C9F8x"
Content-Disposition: inline
In-Reply-To: <03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.
Message-ID-Hash: CUSUHF4BSHVEPPRP25CORXPA2XPHFICA
X-Message-ID-Hash: CUSUHF4BSHVEPPRP25CORXPA2XPHFICA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CUSUHF4BSHVEPPRP25CORXPA2XPHFICA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--A6agx2hINB3C9F8x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:29:38PM +0800, River Zhou wrote:
> This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
> (TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
> work rebased onto Linux 7.3.11; each patch is intended to be reviewed
> independently by the subsystem maintainers.

This doesn't apply against current code, please check and resend.

--A6agx2hINB3C9F8x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ3MwAKCRAv73Ows9A4
iWe0AQCFeEBQrVtN0TykIIxnpJQiSY9Ighsmd5tcqXABFHyeWgEAtHRV+6Z+XFch
0MxU+i3Ieo97F6gI5E0o0ZwJLsYNhgA=
=jV53
-----END PGP SIGNATURE-----

--A6agx2hINB3C9F8x--
