Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2DC606A337
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UjnA049/;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aRUUoFPY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D955A60313;
	Thu,  3 Dec 2026 09:30:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D955A60313
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796286622;
	bh=h6DdDPGbCjZOJTvVZi9NjTzC/4v04Rqnxtb5NLLrC3I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UjnA049/PQhYk7/Rx4rdWQ90JwpXfiFaWOjfYIDVJcDkjSse+8o3pfjA0+y5uqQ7K
	 xefknMMYhqzZWnaMzHfw1SlcEiwCTJOETbNPAtQe0VpUTBuW3ZuB/18704w+yFxjDF
	 PvgsnJwEjcrCgUCnM+5rMrU8K+ztfUc2Tl2CP12Y=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EF9BBF805F4; Thu,  3 Dec 2026 09:29:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B19EAF805FF;
	Thu,  3 Dec 2026 09:29:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D2122F804F3; Wed,  2 Dec 2026 16:50:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796226600;
	b=po7ZDMPZzEULludp15iv4SO4rLJHe/Wtr0khHDoqcc4O8Q2Bj59j7lk7CxZrzCvSvXaJ
	 yeMVVlnoyAFfU3C3NhvAzB8oT+R+uxC1b5uosEvI2iQ0e9Iv+4mx9WwoRPybe6zB+pZhU
	 wfuon6TbIsgh0GEXnKsnFEjSfHawT7CE6GdUsxjGBsGiMPLPz3VKdLJ4huBVd2JkAL9tC
	 UFJRLur9jmaHN+iWSLrsyMQa5AJg4oExibQil6i6qb0pzRGNbuzHWuRte+qB0NuJF8Bq9
	 EE3NJ1+JCU/kxB1LgExuT2fIw7HdofOkEHEL9b4y9a90F8PRBF5pHyDETGwsJ91aGIA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796226600;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=h6DdDPGbCjZOJTvVZi9NjTzC/4v04Rqnxtb5NLLrC3I=;
	b=OlSpfSKUIjMz6OHnf0ctwRZObFegjZaTbOE6QNEmx/QKGHHbHrSMYHoen8tHZzRnyuLX
	 7iQB5KUrtcgMPxVsH7m8NMmQZN01ARhBT3rIIJvD8aWr9wvoMREB6NNzguqsOrmCaApME
	 wzTPjrZzm1b1gRi47FDfmSukFjt7kl8RN5QwJbjHISOxLMYprw3BuwCqJj2W32AITeicm
	 tfkQg4SMMUwo8rq4lRlllm5F/QPw/wRnHHyIrWz2nvbJBvqbOgQoxjDC8t/x879L4e48o
	 2K+FnUr6+Np9WR1HCIB8bnll+aIyVutjrz9oaLhIpCDIeazAf+onZhVvNp8YkjLd18A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=aRUUoFPY;
	arc=none smtp.remote-ip=91.218.175.131
Received: from mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C29EEF80496
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 16:49:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C29EEF80496
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=aRUUoFPY
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=h6DdDPGbCjZOJTvVZi9NjTzC/4v04Rqnxtb5NLLrC3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796226597; v=1; x=1796831397;
 b=aRUUoFPYd+gqwlICaSP1fu14NCKkZ6PEodbs9Q+gTDt7StJRgVdGDUCJ8zG+Rx+jYlqc+9PN
 ebcoj2Vsiv3YTqY5Dkxr70beKKwVhPj+FXGP/Bb9vRX2ABCNizGqcI7Xfjy9Va1TdzX3szdiAin
 X3qwzIrMl5HaS3NRK/T9Fb2w=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id a4a4d155b07cf216;
	Wed, 02 Dec 2026 15:49:57 +0000
X-Mizu-Trace-ID: a4a4d155b07cf216
X-Migadu-Flow: FLOW_OUT
Message-ID: <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
Date: Wed, 2 Dec 2026 16:45:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
To: Qianghua Wang <qianghua.wang@senarytech.com>,
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Cezary Rojewski <cezary.rojewski@intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, bo liu <bo.liu@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261202022209.77448-2-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: L4EMXGJBA7ILL3UDW3FWOY76JQSZSZSQ
X-Message-ID-Hash: L4EMXGJBA7ILL3UDW3FWOY76JQSZSZSQ
X-Mailman-Approved-At: Thu, 03 Dec 2026 08:29:42 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/L4EMXGJBA7ILL3UDW3FWOY76JQSZSZSQ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 12/2/26 3:22 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220 and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack on
> the codec; HP/SPK analog mux is board-level).
> 
> Share SDCA/SDW helpers in senary-sdca-sdw-common.c linked by the SN622x
> module only (SN624x unchanged in this series). PDE and FU paths follow the

well, if you introduce this common module, why not show how it's used 
for SN624x first, then add the new driver for SN622x?

> in-tree SN624x SDCA pattern (sdca_asoc, DAPM widgets). Bring-up only
> registers stay as small OEM fallbacks when ACPI init tables are absent;
> there are no debug mixer controls. Address review feedback on attach/PM/IRQ,
> DMIC DisCo handling, and MBQ volume programming.


