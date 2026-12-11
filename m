Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC08606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aYeEhNpX;
	dkim=permerror header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha1 header.s=protonmail2 header.b=Lnkhs6yM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2FCA86021F;
	Wed, 16 Dec 2026 18:03:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2FCA86021F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440613;
	bh=JthvmwbrpMZkGnRXTZGEI2wZkuCCl1t/E5ZLCmYLLT0=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aYeEhNpXYZDsbu5SPOUB5m8IlElWm0eCW/P4F26ZvDKRfO4bMlLiXewFurP2G8Xls
	 Iu4WiMWP2Mv4reSvYSbt3mtCOZK7FCxWmvmRzLBHZpwR/Shi+9rw1+UK1khbyihUOz
	 zqWEt2BK4uS3puaJcYw7Q6hn09v0MnNFaxAPVOoE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5A0F7F806CC; Wed, 16 Dec 2026 18:01:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EE548F80878;
	Wed, 16 Dec 2026 18:01:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28EFCF80537; Fri, 11 Dec 2026 17:59:14 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797008353;
	b=lZdMsN0BA6UosLTIuS+PkseN9y2SoBnfIKPipNKzvtgMd6Os2ZbE90QalN/zm+skIwR+
	 xKdqojhPRISKP3kct9Gq3Rc1quDaVxxeGIcg8j8C6jWqafL8k3wsZnoDmIAscg32i/+ed
	 PdMX0AVoTR0aQIAEzAioOgo+lUOlGiQIX641pBy4TK2XHGQiPvieBzUjGmPCNJrnKoLSd
	 IFo3cAefSAlECHOmyRfCKaOwIHxRe5j2oCYXHm9lPabZvQNRqmAzs78TrRcCejfS58PkU
	 h8YrUQiPcvSSJmMMGG04VDdbmZxYemp2VJoK2GnR/Kcs2kX/PqnjOSEsCR2ED7tPsJQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797008353;
	h=DKIM-Signature:Date:To:From:Subject:Message-ID:MIME-Version;
	bh=JthvmwbrpMZkGnRXTZGEI2wZkuCCl1t/E5ZLCmYLLT0=;
	b=p1uFRFohkgvyTsOzDp/kZPuBV80YFQuuLSE65ePRrSYtDVISMToCdp5sBDZIyN3xHFsB
	 MYvwfNVHgPRbSZofW4kSJjMbSE2dllJlVdHBHlpsH1fAX1sNJ+n0YFXT5tn1vAQ8IJLsj
	 IzkGfAjxGHom/xF0Tfn8Xsq+pgYhH8+HY/S8nVse1teRg4E0JPyWJ1hERE5VGBpvpm8FA
	 Q6QD/qgoVzS7o0JhJRhdfiqj3Lz61m8joeJUqNxVx63kUtFax/pMq++S0sLj2Za0dt5Kt
	 z88N0kRC748MU6vCDFfGwa6tvOCzf+7tbJPsLjKUZRHq30EZm7D+mPRoUSSQJQAKuZA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com
 header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch
 [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 330FAF8049C
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 17:59:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 330FAF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com
 header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1797008341; x=1797267541;
	bh=bGCfwWAvxBkMSA2zFzdD8viu7AJltKJ1uZf6dO7s7nQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Lnkhs6yMOsN2HbWdjo51mbPtLUHmqi9sKt136Vm0o88Z0oP6wrpLP3oy1kbfyR+W7
	 55B9Fy4cxz3ohAenQwIlbLa289nEpkLXIFi6fbRGA1M/EaZZ9pqr9kx4sS6Usnk/yi
	 5H5dd6loKYUGv4ambxkvWfeQIKc0kUUyBDb94hcOLULEGDpBgaJIp/8Pqvuv3HkQLM
	 xpbOlxVzM0d4aDJzULbbjShPzIgb1ym4M/llK9RZYpGREyY9JaCe/K+IARRqBg5OtI
	 lXbSxXfREAz8IEASTwTrwjMfp8aK+xelFWdXXpKuumgAWxFDRIFNpULHjVEXEIw1Zq
	 dzlMVGEclIxLg==
Date: Fri, 11 Dec 2026 16:58:55 +0000
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Mark Brown <broonie@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection
 mixer controls
Message-ID: <79979f99-077b-4be8-9dbb-e14cbec5e725@dawidwrobel.com>
In-Reply-To: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: f64fe23209ebf22a8d3f2c5a87336b8413f0088f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: me@dawidwrobel.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: CHCDLHESI523URXBO2RONNXGE43QRMOE
X-Message-ID-Hash: CHCDLHESI523URXBO2RONNXGE43QRMOE
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:11 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CHCDLHESI523URXBO2RONNXGE43QRMOE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 4.12.2026 12:30, Srinivas Kandagatla wrote:

> +/*
> + * "Speaker Protection Operation Mode" is read-only status. Enter
> + * Calibration via the "Speaker Protection Calibrate" trigger instead,
> + * so a stale alsactl state file cannot flip the DSP into Calibration
> + * and nothing can leave the system stuck there.
> + */
> +static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
> +=09=09=09=09     struct snd_ctl_elem_value *ucontrol)
> +{
> +=09return -EACCES;
> +}
(...)
> +static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
> +=09=09=09=09  struct snd_ctl_elem_value *ucontrol)
> +{
> +=09audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
> +=09=09=09=09  AR_SP_R0T0_CTL_COUNT);
> +
> +=09return 0;
> +}

Cirrus in their cs35l56 calibration control code also that it should
also prevent restoring stale data from asound.state, i.e. for the same
reason you made audioreach_put_sp_op_mode read-only, so=C2=A0their
CAL_DATA=C2=A0getter returns zeros and the real values are exposed through =
a
separate read-only CAL_DATA_RB control (32172cf3cb54 ("ASoC: cs35l56:
Allow restoring factory calibration through ALSA control")).

Doesn't this also affect you here?

--=20
Regards,
Dawid Wrobel

