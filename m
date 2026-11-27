Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEA3606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=D5Pyr0UT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuzRAnot
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43C336035B;
	Wed,  2 Dec 2026 11:35:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43C336035B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207740;
	bh=uow5YwuXlKcO0g9Jkz803ZWDoc7CC3RNRSAgJlC9GZE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=D5Pyr0UTxDAvanyNDQMnGhmw9vn+utNyAIgxAcVpKxxhJ24+xDCGbEEzc3E8trCpx
	 h6gdGxrGHNMYPmUTPBPA3CEQ6pX529HDWSl5QdPIqJvss+YEcGf2TNOB+kDlQHUL2B
	 SPtjuvA0oxddfrlb0wDvBDDFA/xoz7KqmSZ6VHOA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35331F80C08; Wed,  2 Dec 2026 11:32:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8CC63F80C15;
	Wed,  2 Dec 2026 11:32:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 62BDFF805A8; Fri, 27 Nov 2026 06:25:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795757150;
	b=LtgkMDd5q32erluU+nydgg7DLkKa2guqZiSaYhQXHLwWWLEdyr6YCSLU/Xsz+rcnssnM
	 jdirxY1xTTfqd/ftG9n0aMRRhMOUTI+QHTAMM7Ww44Ohmm07oNEQhZFmTcyXwC7GG9LXp
	 qhIXtmuIYFhl+3lKUIYsgrRKdsZecX4BSNcGhFfYfNdQ7FLDEA9Ab+Ztw3xEDbXopBVRW
	 rYnW9aCnQrpoC4f9GibwH+XcE7+AmWFpYhMtNAAfPKnMWMAKihULqZhsVcmMuViOGSuxd
	 B/EllXpKcfHQzH1tr9Ig9zlsHYqYVNMMkd4MEfvGxNziIATO5G0XZw3vT2scPh7J9ew==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795757150;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=uow5YwuXlKcO0g9Jkz803ZWDoc7CC3RNRSAgJlC9GZE=;
	b=ZZ3y6TBd4V2Q0EF3rOIfeZ6vpZVxuTyZocv18nJrK7MglAZy+M/PTP8iw96wja2bWdEn
	 jwmV92J3bqzHLHc0xbVB52r/z361IU/o0da6v2uru7QAwO6Ch0ePHCEotQ+BQ0HFPaZfF
	 C7eyIV9Nw9AM61ROzs68xFPq2dT0xuqJtjotFSdGouoq3Z9R5945xQerohzhWLPz0S+6k
	 0yLxxLQ2m8t3jSWnA2jlIsUBddXPOcBADkmUCaKd0hbaWixBiVuZUi19wZ/E/iEoFJdT/
	 uojm0rbLSdHVHXL+ZpeVUdgsSsF3dIJIT6j5EAhePR5Vah68P2vQLQRcNC0NC+/ofKg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vuzRAnot;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 02CACF80095
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 06:25:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 02CACF80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vuzRAnot
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso56697485ad.2
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 21:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795757146; x=1796361946;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mA6QiuILmzYuZAEVobBo2J+8o+30ookoao4wSAO7N8E=;
        b=vuzRAnotu6u1Vy16Uq/vO/C6Z3FzM38toM0+TWHHITC8fv1CjlsijyPUR+7Gn/Iu7W
         /BbJq4Yv7Sf5ih5c8uimFe2MkwQoV0KWJMZC/6vfnjrVywGAsz/6iLqBvwgGmv7m2CUv
         W0vX5n6qwRhjsM4gL+WBHXsUaQuusxrX0Vzs20BNtVLIyaFfram0r29sV37Bot/ew5T2
         HcfLpmHKikQZuzVsOwH5jIJm30z69/WVkCzLV3dfoaJ/fPyAS92BkiAs6+opeBFL20Nc
         VhX2qLBHE6sGfzLzPyaoVxFdz7Mf8fZ3PKs6tqwjLgQfeLWBqECz1ScwW0txN0EXqdYF
         avbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795757146; x=1796361946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mA6QiuILmzYuZAEVobBo2J+8o+30ookoao4wSAO7N8E=;
        b=OmA1tMNSckbG0Ogl+jbsPEC1XsEZkZf64V293e+fNzLMqeqbFXQzClmQktQUwS4HGx
         +qHj/hGF5FK8q4pbGcbr0zAMW5dvitFvyZa10Get3VSn4m1uRe9Q/E2gUmqkqqlIv0DH
         cGXUJ6AKcvJqFY393Yb3cVkq+8Rp6+k1bLY0J1rwUEyHvBtnfnJcncVWWVXs68r7WKDx
         vcoGzZKUKgaZCVOmQmFQpWmGAwD3/+8XYUTjP4aqjLCsOMFSfgr1svVV+jYJaRMBnkF5
         wwIZot2TAfRoeEfqlUPuksLsuwFUAN69QJmeEXg0HyuNJI39+CEEyz84n9FnjHuA4sT/
         7lMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHMHTmYXAMfrHJSjdiSB+j2zQ4G9wGUIxDrRyY9BZ/BS0oLKCMNE2npiKO1L/DysI6rleH27wP3dZa6@alsa-project.org
X-Gm-Message-State: APuU4Z+Q5sj/N/b9dX9RQB9aZe1TtE9iyZzy1mxdoZaow4cTb+AJszt/
	cmF1u8aeVAAafrM5WXOjNGly5WkXXyg4/VChL3bQuhtsqlgjWosahLbU
X-Gm-Gg: AZFdTZfHw8XMU0nUi3496RTgt7Tiw64MiAl1gqRS5mgGBYPVa+xxZzXOI41TmFKEkfN
	SIu5pRkNVcqPuZOYcw7akivXCysByVo/L4Vq5kKTwJe7CR3YpGVlQJ01YvA5PG6GZhNwKyHuOVx
	IzuFYvz07IXPNsuqV3pLt2fqePdLwXyx6tkSUXHDkJwJkH5ULrhMeE0RJSkwsvatGQt0hkm6E0o
	IChOVFHvOfjpolTeXKcgNdP2Eu6Sk7rnzfLSeqvMPg80bzOIr33vjdJ3frFq4wmsNCJrLF0Z5rf
	h3HfPR7N6/Ot2OO5q9gI5U5Npa3nTxuJenUkCP9KygBMLRRtc8Rpr0CUbRKyX7QSoT6qR1AamCi
	AMQp8XF2vLm1fS6dLIOgGBr3OY4qymOI/pmVtXa1aRY0vmu9FNu+PZ4oJwLucAcSzIwzkipQKA5
	ME8egD6TvPKCS3azXKnVIIOzsFX5XLLcmu84Fl8tayjBQkkLCpQLgyuS3S7+U22HttxsbV5q9L+
	87Z+on3xUKxc8lw4F8N+TwwJ3iONObM34SkcWYVWwzsAI1s6c/exsZ+dzm1TKp1uwt6a5Z2AAX6
	pBA1/gOp+DRUATTCCyD+3W59BylMeXCYKPshFeIKAvxfV5oyiHo4Ue/QrS1HFofXXC6CRHM=
X-Received: by 2002:a17:902:e88d:b0:2ed:916:2a98 with SMTP id
 d9443c01a7336-2f03f23e4bcmr265847965ad.45.1795757146399;
        Thu, 26 Nov 2026 21:25:46 -0800 (PST)
Received: from [172.20.10.2] (114-137-215-192.emome-ip.hinet.net.
 [114.137.215.192])
        by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84364sm115245545ad.5.2026.11.26.21.25.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 26 Nov 2026 21:25:45 -0800 (PST)
Message-ID: <9814e94e-539b-4729-9cbf-4642ea15e64d@gmail.com>
Date: Fri, 27 Nov 2026 13:23:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] ASoC: codecs: nau8310: Add support for NAU83G10
 amplifier
To: Mark Brown <broonie@kernel.org>, Neo Chang <YLCHANG2@nuvoton.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, robh@kernel.org, krzk+dt@kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 alsa-devel@alsa-project.org, kchsu0@nuvoton.com, sjlin0@nuvoton.com
References: <20261118084214.527804-1-YLCHANG2@nuvoton.com>
 <20261118084214.527804-3-YLCHANG2@nuvoton.com>
 <179518986191.6016.16828944387493140658.b4-review@b4>
Content-Language: en-US
From: YLCHANG2 <neo.chang70@gmail.com>
In-Reply-To: <179518986191.6016.16828944387493140658.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MailFrom: neo.chang70@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GQ2F6BIKC4YYDT6ASLTUAXELDO5FG3J3
X-Message-ID-Hash: GQ2F6BIKC4YYDT6ASLTUAXELDO5FG3J3
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GQ2F6BIKC4YYDT6ASLTUAXELDO5FG3J3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


On 11/20/26 23:51, Mark Brown wrote:
>> Add support for the Nuvoton NAU83G10/20 audio amplifier.
>> The NAU83G10 is a mono boost Class-D audio amplifier with
>> integrated DSP and I/V-sense support.
>> +static int nau8310_hw_params(struct snd_pcm_substream *substream,
>> +	struct snd_pcm_hw_params *params, struct snd_soc_dai *dai)
>> +{
>> +	struct snd_soc_component *cp = dai->component;
>> +	struct nau8310 *nau8310 = snd_soc_component_get_drvdata(cp);
>> +	unsigned int val_len = 0;
>> +	int fs, ret;
>> +
>> +	fs = params_rate(params);
>> +	if (nau8310_dsp_active(cp) && fs != NAU8310_DEFAULT_FS) {
>> +		dev_err(nau8310->dev,
>> +			"For ROM Code revision 00, DSP only run at 48kHz.");
>> +		return -EINVAL;
>> +	}
>> +	ret = nau8310_clock_config(nau8310, fs, nau8310->mclk);
>> +	if (ret)
>> +		return -EINVAL;
> As previously noted this hosld return ret, not overwrite the value.
Got it, I will fix this in the next version.
>
>> +static int __maybe_unused nau8310_resume(struct snd_soc_component *cp)
>> +{
>> +	struct nau8310 *nau8310 = snd_soc_component_get_drvdata(cp);
>> +	struct regmap *regmap = nau8310->regmap;
>> +	int ret = 0;
>> +
>> +	regcache_cache_only(regmap, false);
>> +	ret = regcache_sync(regmap);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = nau8310_dsp_fw_load(nau8310);
> This will set the clock back to the internal clock and if we had an
> active stream nothing restores it so the audio will be broken.
I will save fs in nau8310_hw_params() and restore the previous clock
settings in nau8310_clock_event() (PRE_PMU) when a stream is active:

     case SND_SOC_DAPM_PRE_PMU:
         flush_work(&nau8310->load_fw_work);
         mutex_lock(&nau8310->lock);
         if (snd_soc_component_active(cp) && nau8310->fs && nau8310->mclk) {
             ret = nau8310_clock_config(nau8310, nau8310->fs,
                            nau8310->mclk);
             if (ret) {
                 mutex_unlock(&nau8310->lock);
                 return ret;
             }
         }
         /* Switch the clock source of DSP to MCLK. */
         regmap_update_bits(nau8310->regmap, NAU8310_R04_ENA_CTRL,
             NAU8310_DSP_SEL_OSC, 0);
         mutex_unlock(&nau8310->lock);
         break;
>
>> +static const struct regmap_config nau8310_regmap_config = {
>> +	.reg_bits = NAU8310_REG_ADDR_LEN,
>> +	.val_bits = NAU8310_REG_DATA_LEN,
>> +
>> +	.max_register = NAU8310_REG_MAX,
>> +	.readable_reg = nau8310_readable_reg,
>> +	.writeable_reg = nau8310_writeable_reg,
>> +	.volatile_reg = nau8310_volatile_reg,
> Does NAU8310_RF000_DSP_COMM not need to be marked as previous?
Do you mean marking it as precious using .precious_reg?
>
