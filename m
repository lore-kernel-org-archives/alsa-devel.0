Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF1D606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vhFwT3OT;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROsQ2r6N
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9466360207;
	Tue,  1 Dec 2026 00:25:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9466360207
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796081147;
	bh=WcqSmgBKu++eaF3qvY6ATGTpKUSkbsyQiBjPHbZj3Vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vhFwT3OTsVhCLLXluyxP3mEicX/GsDztQSiX2c8rI6nmGXTE3f9CYZBshdIQljcjJ
	 dNW8r2sLNDDjyIBYUdUMPgSXdTarW7DmiWq+kfy6EoE1jnV/l0xpeOsMYbDyw10tp8
	 /982U9GHas8Wfp4B5/ncz8eNt/2wY/a5ZlXpMdqw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A667FF805F2; Tue,  1 Dec 2026 00:25:14 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 195FAF805FF;
	Tue,  1 Dec 2026 00:25:14 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F720F80537; Tue,  1 Dec 2026 00:25:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796081099;
	b=NA+oHiFNGEGJ9uynQ5nK+DuEkEDx7xnzdR1WgQBoNHIYNpp1/linyG7oVC2G0OeRc+17
	 RzyY1fp3cUOtDV/JXD14KhtF8XoG1oOL3WrRQh4xwP9iuWVDC7fmxiP/8tKAAbuwSYd4C
	 HvGnCcIi/bdYBD/J3sgynCQfNefVg9KW2epRw48weNGLIU3oEWLNIOjQY90P524rPNWgZ
	 ZWPo3Yqkn/Hnm30eK2bWUivUJDXoXYrVUsM3N+0sDCxPxLKkqfowZAdi0nsHA6uXh8IdW
	 qlWZcuWqdTtfIYk74H+eSk+I1CvpmYyR0QdrHXK9GzVJZzu8742sik1h/z2uxbsKhhA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796081099;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=WcqSmgBKu++eaF3qvY6ATGTpKUSkbsyQiBjPHbZj3Vk=;
	b=DDxIKP8SRLw6oBE1oDQMi5UtiGETJSYUo/udugno6AxKFYWeDmFEVkf/4ycw9GE0ydrV
	 6V+nLTsfYmj8xLkwfWOET5ydRhnTULj2RlYtYISwmEpzlkT8voOGbY+fI32DqeOGW3HQc
	 MMI58dRpDtC0bhwVjoAswsQrKepWqBzJs5zSWsjHNZyneUov3egkmJBRviGou1LQRtLzg
	 ZmniVQ+umcBXQll8KFMXDB+/ww7LUtzMtStIyMJngGz7mtAp7qT6BKWURsoQDSJD+MRdh
	 YHIPq6ucztQAaoKw7YVSMjl5P96AmU4BzwuEAQ6vhVJKZq/xR7n7USV1r20pn3kBEPQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256
 header.s=bombadil.20210309 header.b=ROsQ2r6N;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org
 [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6776CF8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 00:24:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6776CF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=infradead.org header.i=@infradead.org
 header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROsQ2r6N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=uLKGEhk3+GiN2BfX/+iLfOJXnWoEq33qI920vUxFEKo=; b=ROsQ2r6N0LFI5uSGSHj+Fe8XvF
	SD0oXONp1sqSd8oAbgxYyz4DGfsdb/zrkouCI0veJwlgwIzYpCTgi/tKHJvgOSiIqrYMJim7KY6wS
	G9WKqD0vC7vSpHzMwJ10k6MjntheLOee6+FmGps/v3wal8qJSL19tbvULAq3jhXbjk7dY1sRnoJ79
	9kTNU/uwXGmTmKhtPGTE6vOtT0yHEq85XnmU8IFd06O0qTgqsTwFUjA6SYw3nH9fH1Rt+6En6UvTQ
	aGSM4vmrfgw7VFf41hLY8DH/szWGUAH9Vz1mpHFvfya/vwSecn9QLZqH/wET/mtisc6l491VxQDnt
	MI5wsuiQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAjt-000000062wL-3t8R;
	Mon, 30 Nov 2026 23:24:53 +0000
Message-ID: <05c5192e-ab18-4036-acf4-be1d46e2433f@infradead.org>
Date: Mon, 30 Nov 2026 15:24:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soundwire: stream: add multi-direction stream lifecycle
 API
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261130224018.20359-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261130224018.20359-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Message-ID-Hash: 5XNSGRQJTD2QHGY4FHXOIA4HBSISNLK7
X-Message-ID-Hash: 5XNSGRQJTD2QHGY4FHXOIA4HBSISNLK7
X-MailFrom: rdunlap@infradead.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5XNSGRQJTD2QHGY4FHXOIA4HBSISNLK7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 11/30/26 2:40 PM, Srinivas Kandagatla wrote:
> Add sdw_multi_direction_stream, a lightweight group that aggregates one
> or more sdw_stream_runtimes that share a lifecycle on the bus.  New
> entry points:
> 
>   sdw_multi_direction_stream_alloc / _release / _add
>   sdw_prepare_multi_direction_stream
>   sdw_enable_multi_direction_stream
>   sdw_disable_multi_direction_stream
>   sdw_deprepare_multi_direction_stream
> 
> A multi-direction stream group with a single constituent behaves
> exactly like the direct sdw_prepare_stream() path, so callers can use
> this API unconditionally without having to branch on how many
> directions a dai_link uses.
> 
> Groups with more than one constituent currently iterate the per-stream
> primitives with all-or-nothing rollback on prepare/enable errors.
> This already gives callers a uniform API and well-defined failure
> semantics but still triggers one bank switch per constituent stream.
> 
> The follow-up step is to split _sdw_prepare_stream() and
> _sdw_enable_stream() into "params" and "commit" halves so the group
> can program every constituent stream's bus parameters first and then
> trigger a single do_bank_switch() across them.  That is left out of
> this change to keep the diff reviewable and because it touches the
> SoundWire core state machine; it can land on top without changing
> the public API introduced here.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/driver-api/soundwire/stream.rst |  43 ++++
>  drivers/soundwire/stream.c                    | 184 ++++++++++++++++++
>  include/linux/soundwire/sdw.h                 |  37 ++++
>  3 files changed, 264 insertions(+)


> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

Unless my linux-next tree is mucked up, this base-commit is
linux-next-20261130 but the patch does not apply cleanly to it
for a few reasons:

a. The last 3 lines of the context diff are incorrect.
b. The number of lines in the Documentation block is incorrect,
   causing a malformed patch [@@ -518,6 +518,49 @@]: 49 should be 50.
c. The number of lines in the source file diff is incorrect,
   causing a malformed patch [@@ -1884,6 +1884,208 @@]:
   208 should be 237.


Maybe just regenerate the patch?

-- 
~Randy

