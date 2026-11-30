Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65FE606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=AOuMBMXu;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hRa8dHxs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 161D4603D8;
	Wed,  2 Dec 2026 11:41:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 161D4603D8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208100;
	bh=ANQHgiIxtvkVN0o2489odr1GxrTKcdyWqy9cXvrAfS4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=AOuMBMXuZaSMnPSBr1Kfe/j6eOqzQOzTGWe4dCBm33vV+pmx7x78l9GGK/9+Fmgsq
	 mTOBHcYd03EIsOsbE7DeoirISJoG3ku+XH585Ut886/QOIkBQw6de7fmqrxWUXQ9fN
	 MCG1uLjgH10IxWFdwPDfO1JaEPbUMiDdookNio3g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC118F89833; Wed,  2 Dec 2026 11:34:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 963BDF8983C;
	Wed,  2 Dec 2026 11:34:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 30520F8026A; Mon, 30 Nov 2026 15:31:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796049059;
	b=WrYodubmiVGbrMP1hO4zmO3BhPYRhBrOLIUZfuTl85XbY4eMSXyXI6+5iv85QC8ncCpD
	 tTxlGPqabjXCVcbTz3gufJZOoJ52Ym2fi0nFzK1VPFW7sKZbyixZLNqJrtiIMhLdVCMOe
	 DfN5eZ3+pOAVgr3KBDwmGkyVQVWXVl1sytWGetS0Abz9qtrD+nyFpU4YO2KOyvf4qYe1j
	 xoQz5VoqPwkLF0U06bjCpJzURwd0PilUPXlC9Rmbu3tTRqD2ZiHOd73nnyyrphL0QaPMy
	 y/JmiwNPcvEWqTfvUFVuoEo3hAAtd8JhG55LUiwTn5MRnAeK0TgybVnptCvtKLhNaEA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796049059;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=ANQHgiIxtvkVN0o2489odr1GxrTKcdyWqy9cXvrAfS4=;
	b=mugKz4v2quLpgv2WI6o7gPhdQuTNb2Wz/CT9kubsyk3thohTyE02/8HGiaZl+QdqRONN
	 IQshFYHckly/7NEs4iSLN3GXCvZllB+RLkT4U8oBIBoxKPu2xJnVP88R6cNiENt7YiGBI
	 qniS6+yma+YxP7WdUPD8hSbcobIQiK6vjJx2dcj1e/OAiJF4YxUlMY8bGJiH0iRwyG7z1
	 7agKDQMIVScLZYBoVZ7ETlD/Wb94aKWZK49JOj/O8KLOYABBQlyLayv8A7vRaIcfewjm8
	 Nn6Bqdjx6hRJmsZrkY3zE4oMEbVgxQNwesKA52ovrG9NBQyDAWQh9b8ZElcmxbQJBAw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=hRa8dHxs;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2AAF6F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 15:30:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2AAF6F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=hRa8dHxs
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=ANQHgiIxtvkVN0o2489odr1GxrTKcdyWqy9cXvrAfS4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049056; v=1; x=1796653856;
 b=hRa8dHxsmq+vcHoEwmvWpEpW2rMk1z7z1gniCdcIr3OKTZsS3w7PGs+20wxG1f8Tyxz56r/Q
 RyP7J7JvzH7z8LiGiqDIsZaaGoIYQGnkhoJSvxjVntww+af3Kd7ydCF4ZoXrVhvuLxx03YA2qcy
 E4ok8x5XB8xUVpjYEMXELf90=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id 2163897bc8bdb266;
	Mon, 30 Nov 2026 14:30:55 +0000
X-Mizu-Trace-ID: 2163897bc8bdb266
X-Migadu-Flow: FLOW_OUT
Message-ID: <83fee173-9f1a-4f64-9df1-de89940e8664@linux.dev>
Date: Mon, 30 Nov 2026 11:39:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] ASoC: tas2783-sdw: ensure PM runtime active to fix no
 sound issue
To: Baojun Xu <baojun.xu@ti.com>, broonie@kernel.org
Cc: tiwai@suse.de, andriy.shevchenko@linux.intel.com, 13916275206@139.com,
 alsa-devel@alsa-project.org, shenghao-ding@ti.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, k-yi@ti.com,
 henry.lo@ti.com, robinchen@ti.com, niranjan.hy@ti.com, pin-hao.huang@hp.com,
 Syed.SabaKareem@amd.com
References: <20261130000912.492-1-baojun.xu@ti.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261130000912.492-1-baojun.xu@ti.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2APW7I7IHYDLEOF4L7TNJW7ZVBKXENQH
X-Message-ID-Hash: 2APW7I7IHYDLEOF4L7TNJW7ZVBKXENQH
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:01 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2APW7I7IHYDLEOF4L7TNJW7ZVBKXENQH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 11/30/26 01:09, Baojun Xu wrote:
> Fix an issue where sound output fails after multiple reboots.
> The driver now explicitly ensures the device is in PM runtime active state
> during initialization/resume to prevent the codec from remaining in a
> low-power state..
> 
> Signed-off-by: Baojun Xu <baojun.xu@ti.com>
> ---
>  sound/soc/codecs/tas2783-sdw.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
> index 08b37e7b3a9e..86c1fb153abd 100644
> --- a/sound/soc/codecs/tas2783-sdw.c
> +++ b/sound/soc/codecs/tas2783-sdw.c
> @@ -1105,7 +1105,7 @@ static s32 tas_init(struct tas2783_prv *tas_dev)
>  	pm_runtime_set_autosuspend_delay(tas_dev->dev, 3000);
>  	pm_runtime_use_autosuspend(tas_dev->dev);
>  	/* make sure the device does not suspend immediately */
> -	pm_runtime_mark_last_busy(tas_dev->dev);
> +	pm_runtime_set_active(tas_dev->dev);
>  	pm_runtime_enable(tas_dev->dev);

There are two issues with this change I am afraid:
- first why would you keep a comment related to mark_last_busy() but
remove that call?
- and then the set_active() is typically done when the device becomes
attached, not when the driver/component is probed. See other drivers for
reference, e.g. rt711

/*
 * PM runtime status is marked as 'active' only when a Slave reports as
Attached
 */
if (!rt711->first_hw_init)		
	/* update count of parent 'active' children */
	pm_runtime_set_active(&slave->dev);


It does look like your driver is indeed missing the set_active() call,
but you added it in the wrong location.

