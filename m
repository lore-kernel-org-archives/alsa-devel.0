Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4090D606A32C
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mCt56CEn;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=bCL29J/3
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C11A260365;
	Fri,  4 Dec 2026 20:41:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C11A260365
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413318;
	bh=EJ3ql3UQh5AsLWDsIzGKSWCob7U+daxdaFsay2ilRv0=;
	h=From:To:Cc:References:In-Reply-To:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mCt56CEnv2U+zMbhAwje70CbR3Ves1NG4Xbo/RCzqw/fDPb+e9RdxGA5x24u2LyRm
	 BHhhm5XHXQRXwrb/NcB9PrGs7rKyB95im03P5/iBiv1uG5BCoQay8kmg9vt9GYAQ/L
	 PSdLH/4MhIMyli93OYxWim0GPNQqKj2N2sgzzMAc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94BAAF80693; Fri,  4 Dec 2026 20:40:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A732EF80695;
	Fri,  4 Dec 2026 20:40:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8F46FF80580; Fri,  4 Dec 2026 02:21:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.53.153
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796347302;
	b=nnlN3pK3gmNP0M6Q4I2BKbzpTmMo2d1ybB3e2V3AxkFTFDU2U5kOIfPmt9Y9an+CKK8m
	 EX0Yk+FvyI9haokM8GxkfwoOFO6k/bu/KfYjtD51aNfnaS2lA2IYPtWWdtfGm9sWHl8R/
	 pHUMMSXtgF/+cyJrE6fdqo734Lnt6FauZYMoSPPrTuSKJKi9XlAZ2C0AMJfcrZn28Ac2E
	 3yXF/OOF7nB+/TEVQz2H29ySHXzOBlz9tpglb1YPPmwqrI0/vrWJzvaL+xzaFt8zuNq6H
	 HqUex7Qzr5YJUBWa5VbYj/o7ThsFp2EMp0CwctMLnZope2wIy+s+3eyfkRri+ixKiMg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796347302;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=EJ3ql3UQh5AsLWDsIzGKSWCob7U+daxdaFsay2ilRv0=;
	b=dPSkL+67EDFGTLIOVQQnunIWvgw5sO9/nG0kIBmj1i1CVobo9V6jrYHXnYOzA+5GmWiO
	 n0WGJ2DnRe/h/tD108EwLEHg1hgXx/uOqAuigYX8D9UAbg6DZQlx9QUKJDAk7uaItxuFN
	 Gbv2+Eb5/h5LLvY/czhD46RJDgzA/2IiA1QRxEdLTOh0g83Y+SNNzVI+mo6dNbtLwoMXx
	 D82N6h3AGrJR82BKDx+SIQxYDAKqG9Wx+lyzbUvyQctu8gEnhuAris8Inf+e2csEajFXA
	 m/84pP6Fc2xkEI21zN3ERCo9BoTREuQKLVP/uX49fYE18uWyzdUmqKSePxVlJtP0ZZQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b="bCL29J/3";
	arc=none smtp.remote-ip=160.236.53.153
Received: from mail-m16023653153.xmail.ntesmail.com
 (mail-m16023653153.xmail.ntesmail.com [160.236.53.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5D264F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 02:21:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5D264F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=bCL29J/3
Received: from Wangqianghua (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 570a9b999;
	Fri, 4 Dec 2026 09:21:31 +0800 (GMT+08:00)
From: <qianghua.wang@senarytech.com>
To: "'Mark Brown'" <broonie@kernel.org>,
	"'Pierre-Louis Bossart'" <pierre-louis.bossart@linux.dev>
Cc: <linux-sound@vger.kernel.org>,
	<alsa-devel@alsa-project.org>,
	"'Liam Girdwood'" <lgirdwood@gmail.com>,
	"'Jaroslav Kysela'" <perex@perex.cz>,
	"'Takashi Iwai'" <tiwai@suse.com>,
	"'Cezary Rojewski'" <cezary.rojewski@intel.com>,
	"'Peter Ujfalusi'" <peter.ujfalusi@linux.intel.com>,
	"'Kai Vehmanen'" <kai.vehmanen@linux.intel.com>,
	"'bo liu'" <bo.liu@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
 <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
 <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
 <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
 <bcf1efde-187c-4bf0-98bf-0dbf47ab7cfe@sirena.org.uk>
In-Reply-To: <bcf1efde-187c-4bf0-98bf-0dbf47ab7cfe@sirena.org.uk>
Subject: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
Date: Fri, 4 Dec 2026 09:21:32 +0800
Message-ID: <000601dd838d$cd1425e0$673c71a0$@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: 
 AQHxj+PzLyzroMojeJQgeFiiELZ1pwJbcNzRAkxfw6UCQbfH4AJOb5GkAkSup0G2yBXzAA==
Content-Language: zh-cn
X-HM-Tid: 0aa23ea467ec09d8kunmbe782076158215
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS0pMVkgeGh1MSh4fTkhDT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	lCQ0NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bCL29J/3u9xy66Kr+Nk5SMV/YVaYS9auia9zkbsNQaXdHgBhem6JLtzdOpY5KNv38O7ftgkFmZLF0OMfT8WP4CyyUnLvfa0UUNEkjASD82RIjsyJaGxYte3vF22U1Lo2ACCN99TY1dcqtpMCvPq8PFkAQlqiZNMynOFxX468Ug0=;
 s=default; c=relaxed/relaxed; d=senarytech.com; v=1;
	bh=ED/eyD2FozON+eiPnwYLA/YZ+X7yk/PJY0vN4CtAozY=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: R2AVTXQUQSAIN6BI62OKIATN6TWHZD4U
X-Message-ID-Hash: R2AVTXQUQSAIN6BI62OKIATN6TWHZD4U
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/R2AVTXQUQSAIN6BI62OKIATN6TWHZD4U/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Mark, Pierre,

Understood =97 I=92ll respin the series as:
Extract shared SDCA/SDW helpers from the in-tree sn624x-sdca-sdw driver =
into
senary-sdca-sdw-common (intended no functional change for SN624x).
Add the SN622x driver on top of that common code (plus sdw_utils / ACPI
patches as before).
I=92ll drop the v3 ordering (622x + common while leaving 624x =
untouched). v4
will follow that split unless you prefer separate patch sets for (1) and
(2).

Thanks,
Qianghua=A0=A0=A0

-----Original-----
From: Mark Brown <broonie@kernel.org>=20
Sent: 21:23 12/3  2026
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: qianghua.wang@senarytech.com; linux-sound@vger.kernel.org;
alsa-devel@alsa-project.org; 'Liam Girdwood' <lgirdwood@gmail.com>;
'Jaroslav Kysela' <perex@perex.cz>; 'Takashi Iwai' <tiwai@suse.com>; =
'Cezary
Rojewski' <cezary.rojewski@intel.com>; 'Peter Ujfalusi'
<peter.ujfalusi@linux.intel.com>; 'Kai Vehmanen'
<kai.vehmanen@linux.intel.com>; 'bo liu' <bo.liu@senarytech.com>
Subject: Re: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA =
SoundWire
codec support

On Thu, Dec 03, 2026 at 01:35:28PM +0100, Pierre-Louis Bossart wrote:

> My preference as a reviewer is to focus on what's different between=20
> drivers or specific to a given hardware version, rather than scroll=20
> down pages after pages of identical stuff. It's boring and difficult =
to
review.
> I don't view the extraction of common parts as a major risk for the=20
> existing SN624 but it's not zero-risk either - every refactoring can=20
> lead to mistakes.

> Mark, what would you recommend?

I would tend to prefer to factor the code out of the existing driver =
then
add the new devices rather than add the new devices and then merge
- as you say it's more code to review, and if there's two separate =
copies
with potentially unintended differences there's always a chance for =
things
to go wrong in the process of deduplicating.

