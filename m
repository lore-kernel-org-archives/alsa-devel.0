Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A56A606A33F
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PLOS/xq6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWXCn512
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0541460237;
	Thu, 10 Dec 2026 00:21:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0541460237
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796858522;
	bh=Ec9JftZYdENkyq/JubrO/fbGoV/fXqKoBpXpEAn0S5M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=PLOS/xq6eqtjPti9CmBW/lfTf9859uo9I80pjlVSGvTvezP6UU8bqk8qUMWZpxYc3
	 ozDNephKorALpD0/T5i29ZztmWnAPe/VodQ/CUdIPhHg7m4LdCJzHPzUYQRb0DdJWl
	 /vQROc5cY2u1K6SVD6iEYBjDjUCX+Rp4qVZxxsq0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2A187F806BA; Thu, 10 Dec 2026 00:21:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 73642F806C7;
	Thu, 10 Dec 2026 00:21:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 71C3EF804D6; Thu, 10 Dec 2026 00:21:22 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796858481;
	b=fEzzucptrvIWr0ZMEWUdw2D4y53DDfQ9XgxdLlpNG46h/PAqWmTsFGqnyjbSsrFmuSrE
	 +Yuz4TIU+S0hH63e8kgmSDnGjngWZVbAFUwwrujNWm4Xk+k4zErAwShdyvy12bGZzdoWg
	 9hvIRSAyhTKFG/CuELmWBxJozZCRS8x1Xb82OMqXkVdIitPAtEZO7pF3uXnRbH3t+saXt
	 lUHPR5IZH1i4i6634u6K9kj/koqeCjR7goQMPF7rYDe+xOh2hM/fOWFziBy2pNhfUG7R9
	 9QLxFshO9pvJArlew7k1P8MUQRLKbvvqz3MTuWleS0OhYbiSUGPY2n9z9YWr9hMM4hg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796858481;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=Ec9JftZYdENkyq/JubrO/fbGoV/fXqKoBpXpEAn0S5M=;
	b=kz9iMSSOcz0f4kf6HkNkZfeRbO9jnc1KhvQ7Y4q+TBsg+JLqU/gPtL6xyndX/tuQF4vX
	 1isIWdaNT3yHCOzMXshpcLwxx82J6Xojd72FIRyh/Z/u3dahDJ613fd08YHMWWcdqeTaz
	 WqTBNV5RHgDyaom4AnbH3dbxq5dyMhrTopVjL8/9GhYK9BBWeMsIB7inheeVcw7VZbd8P
	 wsqViwo9pbigMiy5v3c6oFWXqTsjfybs7SfA8GEJUVv128b9K2KXw4Lv3yKMBanrXMRjo
	 czL1+xaKepHnN3wBp9yuKNRv8YqLEKbuXPv13uto7PSg/Yrt7s2cpz5NK/SrmmQQHZA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mWXCn512;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 43EA3F8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 00:21:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 43EA3F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mWXCn512
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 002F8438A1;
	Wed,  9 Dec 2026 23:21:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8471F00A10;
	Wed,  9 Dec 2026 23:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858476;
	bh=7Ryx1NcT/g9DnvECcBMG3n/IWM0Ddji7RosAvX0wJiI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mWXCn512y0jhUY6jvEFMw9lT38pdyt+plzc1G5+8bogH0RJT0L47A/DiRPHaQ0gie
	 6LC1IxVLlmBxrCInx2gpK1I0db/qe2WuJdFF8PUc49e1dcXfivedQzj3dbtEJQDAgb
	 xZ917jVYBcy7WIAgAvVJmT5wNEVDemXs/kQqygpumC/X1xdiABHOq5AoFjlRbJ5Swx
	 fS365Nd0AB2AJAJWznwXl76k291XH/N45xtl9W1GgoHmgeR1pPhWf98p8rFs3ZIUom
	 utw6MBJ7usVv4+y17LSHuYZr+pbj4qmF+Kl+de7EIZJLxDwF2nCAfZgi80qMQQhpA3
	 TYTn/pw2l+DxQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to
 the VI module in normal mode
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
In-Reply-To: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 23:21:10 +0000
Message-Id: <179685847050.65207.10583613060984720896.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1427; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Ec9JftZYdENkyq/JubrO/fbGoV/fXqKoBpXpEAn0S5M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlH6XfZJtVIpvFb2irq8i2+MKz7P7TVRP4VdqOqji/U
 tm09RpLRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYSJMzwz9TZav6lo4Zu/0/Y
 aef+n7jWeE7hq/O1rjynrAIt3zoHXmdkmG3X9UA99+RBo9et3RM80vcIxV7rOJ0z4Y8ep0qw9d1
 0BgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: IETXTAIQPD7OIWN43TOK6V225UAELMO6
X-Message-ID-Hash: IETXTAIQPD7OIWN43TOK6V225UAELMO6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IETXTAIQPD7OIWN43TOK6V225UAELMO6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> In normal mode the VI module needs each speaker's calibrated resistance
> and temperature, otherwise thermal protection has no reference.
> 
> Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
> and store the result of each successful calibration. Values written
> from userspace are range checked, and a graph whose speaker count does
> not match the stored set is refused instead of being partly configured.

> +
>  static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
>  				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
>  {
> @@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
>  static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
>  static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
>  
> -static void audioreach_sp_disarm_vi(void)
> -{
> -	guard(mutex)(&sp_vi_r0_lock);
> -	sp_vi_r0.armed = false;
> -}

Here we delete a function...

>  		rc = audioreach_register_events(graph, module);
> -		if (rc)
> +		if (rc) {
> +			audioreach_sp_finish_calibration();
> +			audioreach_sp_disarm_vi();

...we add a call for which will break the build (it gets fixed later).
There are extensive Sashiko findings for this series, many of which look
valid but I'm a bit overwhelmed trying to triage them all, please take
a look.

-- 
Mark Brown <broonie@kernel.org>
