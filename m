Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A556606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=T12sg9hW;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LgxyaMtl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CAF4E603AE;
	Wed,  2 Dec 2026 11:41:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CAF4E603AE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208084;
	bh=00GdZ8X1PLyCaL9bnSLqhngHjG1Q2vjpD2KPZYucZlk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=T12sg9hWV7eZMOpWxzQKM/zKTZCUJhAZ1C1nlXIXJVkfrN7ERnk5/wZ5zmTmzIyhI
	 ZDSBetLpXaC/BsaySwUX9BSwkwJhK4hbZLV6UqUarcRkzHRzdoIjbSIk2d9xL/zm/A
	 TYiOLd6NEGhQBBl3e4Dyo5rSiBTh9Zcv99Vx2mJQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2EC2EF8075E; Wed,  2 Dec 2026 11:34:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 13AEFF89818;
	Wed,  2 Dec 2026 11:34:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2A4A4F8026A; Mon, 30 Nov 2026 14:52:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796046757;
	b=devpgftn2a3kP4hcPW2UOS/yMaz//aRuCqgcsr/gJmZNIRFTHTOuTPZr0xrHml8mj8nB
	 n78oFjUAwCEvFwP4WPAvjar80zlTWx1TQ5qAfvPcoChbmHZ3qtMfC/xeQqnMJG/W2WAxV
	 BE7P2jId0PidC3ktPBUXe3UXM3IEh1ZHEbk+JYsLNiMtWMMBsv4/r/AuP1CFjrkxfRsXx
	 3PD7Lb1vaw0tadpGHTdwGwuOwVw9nNoHQ0+6bkr8EqU/s7alFSUgxtSI7gfrGDkM0D1RD
	 abauNpMr7io9OvpXCTxhm+7t++O29BZ4sl7dVlHSnBblVf0XXwq7e6YeNBEjqe/Rn6g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796046757;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=00GdZ8X1PLyCaL9bnSLqhngHjG1Q2vjpD2KPZYucZlk=;
	b=qf8Nq9wi7oRXDF8n/qu2tfiXRW9iE4hsyZ7nIcoe+EZ10zfE6zUnhmGc7OtyVDGNfWw4
	 7DgSbhJqiq3p5f3PutJJCPRYtVpHzyeUk134Hez1WZBoxwj98zDrL/qfaVHoBx83qa8GE
	 JJrN0A8TqsCsO8hnbAR+oh9AqA4iR+sH9YXURQCVHUO2qTCyOKTYLs+RdnJs7msqIhKdG
	 jRdr5X7XL7g19iyRxZxFxPiuIW+7Bf/rjdosoIbo9SR5y08aiL49DemURvzS8xN1HU7ii
	 RajoE8zjl/0ZoMKMcv/x/+SNcK9DdFX+aZ9t0f7AGOtTA9pmUjs+5q726ix2M5naBlw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=LgxyaMtl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 44621F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 14:52:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 44621F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=LgxyaMtl
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so72704535e9.0
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 05:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046755; x=1796651555;
 darn=alsa-project.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3ukpBmkpvM7If9V0Qzdr21BaKjRs4+Fk1f4AxWY07g=;
        b=LgxyaMtlgehm2PPR0lAGW44fKWz4wNxKWgTExfETKXouMJgkSwIRVjnDKo2rNIy2kN
         On2HzQPc0tRmiineo6fVbtPgNgJh6qtdSgDSnoqT06d3yYzbaIiD+Q/Tt2ZLR20Lvy24
         Jug/VM2vx106FmEVF8iZWI2xJduokpoJrYpmZPXachnG1ZY9BWYcZfdTzIdpuQxlEoDf
         fgBpQALPvbYkOpC3sZvRorf+JrzZkv8XzOjAmrd1nmjVmFR/fAs3TNXrirklbhFKmplI
         iBL8yI+9Ui+UL8sD2NRNzZLJTEwNIn3Mvek5B58x22DiIqMQej0m3qD1VOEPqT15flJq
         Zl4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046755; x=1796651555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3ukpBmkpvM7If9V0Qzdr21BaKjRs4+Fk1f4AxWY07g=;
        b=F+mKfxuOHZFJgCeEgdvF9n6HK9j5HyYqjb+QYwjRWcb3opXYrHRljBKjnV4+cwES2y
         +qecZQNIU9mvU+BthJBFTYynHmusjSCg6DTGEq9NiuOC50K7On8Wih3Z+OqUbeR+F54J
         X6SheW93mzYf5TmtbV0/jYI6XiGJCZuHRFiXwbu5w5vVsrbPzmjGrxpDQ7kNkyJRxev/
         Ky/eHgRXUpSytaXIaWBaueaAwPsQDQ71tZ3454KxT3kKuK29zfXzR5zGN74NUY0TvOxu
         BVi8vVw0DrtjSGKU+5uk6WRYN5bjubRRKWMRyB1wor6TTNw/m9e4t13w1lPinsN6+WhR
         sOVA==
X-Forwarded-Encrypted: i=1;
 AL+hErEJAoeSlDDijJ5v3FuQUxi15/rcrwD9JuBHlDLzkD1gBNyMErhT0XZ3UQK28i50fh78no6Mh/vOjT+F@alsa-project.org
X-Gm-Message-State: APuU4Z+d+Rd9DcK8vxkEGe2iRJmGTTk5ZTnAE+GLjdAhHlB+g7mC8W66
	Fu5jxUWF7+wfsdSP3ZAkJSZfF7YowXHYtfD3awa1I4kbKPLyBrotpfzKBqqDhAQ8vHQ=
X-Gm-Gg: AZFdTZdBeRyv+u1UsbAARFRnxKaQOvjEFUgjt8GJl8QjwCHqjL5mhztr93gyWfaR81v
	XYGokrrCkrF8GtwABZwZIWPD8WDkzzLsmcwk4OspPkh+vvBoEmhawjXKDf5OD/Vfa0rCO0luGmO
	SrJmI5R/VwZ8bnvoKrR3XTgPf5TYS/WqmcM5pVjTO4O3wzRt7EEYvDxwDHy5SeUmZR5Iw9dW1DB
	QjITg6TR91sjV6PeqPE22FR+F5TX3dyoNGr2lfOmV6vfwK6LvLvI9Fk4ObmMqXn5q4Yjn/wMCqm
	3SJ8Xh5hKakdy7n2kTFGJUo+/XFmVbwNs3qCIfdR2rFZ5qIzbPTwGIpy1YuvvEwfi+vAlgDadWG
	CP7exeTmG5GraOxZIFUjkqDx6j+30dHANQHYCKohSBJTrkH9lkeNd+vgIT+9FEcwyck96fa9Vpr
	9Wq16tfGYKIUsS68vyO7JzJzCENFgr4rz3lEvzzYK2lbyLWEnSIY5KMA8n5todoIGOCsmTfN3IV
	cE3rlEkOnJgOZtSpbthWnErmk15U99X6zomQivLz/ju6n9tJ0VkPctRH1T1n7TR92d/zkNkApC0
	/M0t7ZegInXZI0lONKLz1XhWlXvaskic1kYhMRI8ddc/X/frS5XkgPU=
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bb8892692dmr619700105e9.22.1796046754796;
        Mon, 30 Nov 2026 05:52:34 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4ab6b205443sm68396837f8f.39.2026.11.30.05.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:52:34 -0800 (PST)
Date: Mon, 30 Nov 2026 14:52:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH 1/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Message-ID: <aw1-kXWSesyxNj18@monoceros>
References: <20261130081210.40316-1-qianghua.wang@senarytech.com>
 <20261130081210.40316-2-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="b3cxvyb2w3lfm3hp"
Content-Disposition: inline
In-Reply-To: <20261130081210.40316-2-qianghua.wang@senarytech.com>
X-MailFrom: ukleinek@baylibre.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7GPBRKFIVUQKGDU4WU2J7S7VMTGW5CMN
X-Message-ID-Hash: 7GPBRKFIVUQKGDU4WU2J7S7VMTGW5CMN
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:59 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7GPBRKFIVUQKGDU4WU2J7S7VMTGW5CMN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--b3cxvyb2w3lfm3hp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 04:12:10PM +0800, Qianghua Wang wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/soundwire/sdw.h>

<linux/soundwire/sdw.h> already includes <linux/device-id/sdw.h>, so you
don't need <linux/mod_devicetable.h> (which compared to
<linux/device-id/sdw.h> pulls in a bunch of unneeded headers and thus
increases the build dependencies for your drivers).

> [...]
> +static const struct sdw_device_id sn622x_sdca_id[] = {
> +	/*
> +	 * SN6220: 0x184c and 0x6220. SN6224: 0x1850 and 0x6224.
> +	 * 0x6220/0x6224 follow SN624x (0x6244) part_id naming; not 0x1864 (SN624x).
> +	 */
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x184c, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x184c, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6220, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6220, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x1850, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x1850, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6224, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6224, 0x0, 0x1, 0),
> +	{},

No trailing , here please. And if you ask me, use { } with a space in
between.

Best regards
Uwe

--b3cxvyb2w3lfm3hp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNf50ACgkQj4D7WH0S
/k50DggAs42+N46g/yJp8S3lyvnTNTES0xREbxlPdNz/fuzyV89aDAIKb8BOYxXd
oGQktbDG3FTU0l2SATpBmU2bgJQRX1OXKnb4vPl7RT8n+KZGmDhpD888XmebdATi
BcMinXchsoRtTUzpaaqm+j6BzSU6HA/8LlV6Bf3pO8UcTx9He8B6K1E1jBOElx1T
0h40Saq4g06/wu2n01hYDtT/xtcMzVMH5kmj5VUsusvgKuiKhJneNvvTLryHSYEp
+6vkp2JyE3L1xUhRThDi/jS2wNwH4tVncwb1d5TKuVOIcATbLzjqfP/AspSGvhQO
fBD706R2eRReLyF6rp5xOFEqEbkoNA==
=qx+Q
-----END PGP SIGNATURE-----

--b3cxvyb2w3lfm3hp--
