Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD137606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Z6m6lQY4;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=i3ZFESK2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C269760231;
	Wed,  2 Dec 2026 11:31:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C269760231
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207479;
	bh=FmkNZhp44013JsB8U7s6WWZfFCzsGqHD4Nj5Ff1rkPc=;
	h=From:Date:Subject:To:Cc:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Z6m6lQY415lockuNISsDZB3w+ft3p3TrmTc0dDjIK6MV1jo4NmwuX8g7uHXaZ4oSF
	 7FQZS6hj5/npo1E8uDucaB3rt0WnWbGvzNLs/z9CRcCDBqd0mQQnC9q5wdUelmEh4a
	 PJZ02gDrTe6UKHrLJmyefm0AfWFzjkYCQDxpaXuw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B18B7F80602; Wed,  2 Dec 2026 11:30:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7CED5F805FE;
	Wed,  2 Dec 2026 11:30:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 78535F80580; Tue, 24 Nov 2026 01:07:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-0.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1795478863;
	b=U+Jny6gpiKmGjqdnEGxpPBrzJnFZjodV/fUeSd9U/hHtk1Qts/AYmkyjwlzxbucWLNsK
	 y9CzPHh4EjD/B09RHoC4I0DpUHo9p5aErDfBoECVuqqWoJ7sbETDMwngaBycO9MRzp7bn
	 D92okd0MUbbfDH/xIvIIJknql+OkCod5hew4wEooZCuF8tYwWBl+ByDWYU/rmQ/L8u0P7
	 Uk0k7cxAXz9Zqcv65JEYXJDBbB4BphDMNXVJmlc8sLfwkvTMRJPRTyaQNmRqULOEkXaZi
	 aBDHgEQ1iYT8ktaAgiIZv7vcOjC6tEOo2HghlMB4R6DYZjrhAsqWnJNCPUEnm0ci9iQ==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795478863;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=gg3oyqqmx+4NwINqWNMbTOdeKwaFduHduAU5opsajAg=;
	b=qyNJTta/m9QdzfBcfOptvRGwH35mldGEJYFkni+AvJ0AQw8wOe1YNTeIqhd0J7s0LDbp
	 MAl0xC5CEBKOnG4sBQv6Dbdmekxx/cr7EDeKfdUKHsT/fcOuhg2lU6Ft1UTh8T7zwIUim
	 c4y5X0YL1rzvltXrpkZPxSCuBShMkhbW8UKc4VQ0Me/wuMprE0badzzwsQCF/5kKySh5i
	 RGHNLEUdh1/6G+8L45KdvgkJKEihzdv3jlfM9/cnJDobgx6rPikMdjNiOIIC5j41SkcV0
	 GFICwfPuL72Bj7BZgAhbrY5o+Hu9E6xLdWPJzHtEJQTmWz2zYWZUXJd/cE2Sp4fTMIQ==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=i3ZFESK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F1EF5F80185
	for <alsa-devel@alsa-project.org>; Tue, 24 Nov 2026 01:07:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F1EF5F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=i3ZFESK2
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38431138772so5010409eec.1
        for <alsa-devel@alsa-project.org>;
 Mon, 23 Nov 2026 16:07:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795478859; cv=none;
        d=google.com; s=arc-20260327;
        b=qrg6rf/WvEUwLFSg1XeKEfr4EvkXoWprPkGx1xVeijz2Bu2y34EdXkMVtvEMFKIgM0
         xLRH384xUsebvefBHjN+gewcKO0VLkS7xkOv//rkawlHhdM3hiDZSDStAbr89meTKbHp
         mCuxyyEv0kWi8AKmvaRL5c9I3JtnxzKDRSvQLDBwUCfjvpJk/1yPNQqO7vUQ1v2s6qs0
         xlSnwPiaTh6Gpup+UTrgYcPf6kfOCHK0bVFpKs1fohi56M+abB0u0FmrC1i7kIB/T2mY
         3KyYcC3y13QDhQ2TPXzFD8MfTjzmvb7ot+vL1mp+lHXO7G/RAnivs5jna2MIK+88g7Wa
         /Lbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y8IxKlyxfTXYKsd/Bbn9cZ8OoNIHvb+IwikybQv7m8A=;
        fh=nmvE2C1cVUNcTX/wZ0F6+qjG2RU20VVDxkW+ipVCxXM=;
        b=jWMyXCCcqcymabC/PLxx6Rx/3g/XVEO7JdvpTxY7cc13+4L3YhN3W9A9DXPlznUEEm
         fjN3U9TRIzdzaP3VPWMvOntd1Q9GWpWokyDFk8jO6jWaHxh03U5sxPKAqhmeoNLjnoF5
         JqrECW/GRTlUxoIXo7sed4b7TUaWT/QOIWSQdpJXhzrOUuk0J6LGti/9fDwEGN3f7Jf7
         AXsFPp0N3Y65r9pjiL/E9hsVPHuI3xnQTJfgFntJe08esMH9R7J5Ut6pNL+1prBOMmqc
         +zY/8FUArySVMJYo1h6KohMf50V7dWIT7K4RZyhOu7mNZlKMESpVLbtbwg9gcjhNHkwH
         5rKA==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795478859; x=1796083659;
 darn=alsa-project.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y8IxKlyxfTXYKsd/Bbn9cZ8OoNIHvb+IwikybQv7m8A=;
        b=i3ZFESK2tF8m0uc30jtUU/rFo0pHZRJng8c2ZMUPAA0MJrrENOwUIW+dG6cAvfD6XR
         jJ5ITHtAkM8K1KAmRh5468In32oIHfuP80bKh1bcg/UzO/89kYq++FTROCMBhOIDdDI7
         7x+O+44B0RPQrwgE7uuUwnUIi+8IFO9sZo+tMVVcbT2uzyuxT5E2coLgrO1A/wym/IRz
         q2ASqvkEfcOIlgAwXWvq8T93tLKsTX+1NsnlSI5DQFazTRYWoIDTwDa07ERqEVasNhP5
         G4QYrMdkum2ZBN24f/xf2mQDyrigEKy7UQhmtb4haHDqYyd73BTxBcjIDgjfCEb2DlOZ
         CofA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795478859; x=1796083659;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y8IxKlyxfTXYKsd/Bbn9cZ8OoNIHvb+IwikybQv7m8A=;
        b=HUdQZ8fTlyfLy8o4vbO/xiPSvagTKTvtlaAdP72JaCkffe+hnxeMrXZOuYfpxsaVPF
         Kt5FTkYM71fPg4hxr495qfyvWoY1Z5qwQPSizm8Oi4lyabqjzaWHXL8EHv+tmdxrMjaR
         wEYq64zlGn75ex5G8TZVL1lLZkWgL0gcyLk+YzgpsX1uhcbI5vvGe7HL8nGn8sx7Hy/j
         9c/RodPREzxX+UVvjFcOOvOdUM1uOcEsz7N91bAhnBSXgiAFObwHxUsmsuRXRozB3eVi
         IHcBKarYlcKElWNWw7TVl9rOTljmwIB0MCnSXBKSIhL5QERixSIFfXFnE1k4OKmHG4lm
         YKkg==
X-Gm-Message-State: APuU4Z8m2kvyFfdGmmwr4YM0iXwmGXJ/gs7Q8+d8gAeHOkmaVBw8YlqC
	9u5ASWUAgX4UvJEsyjPJGvZYq2/t9ROPwqMwdhTw5HWdfwVEkBXKKQ3iPgCpvNiF4yIaoYhDZee
	NaaZfL6krEHJadeVlDUhT8IUZaBtvBMI=
X-Gm-Gg: AZFdTZcrTfMINlu6D/fc2twHdwbHlanXYjaQUlG4UawwvoLT6VHvmLHflVwhce69Ha+
	0iOS/WZ5aEIhY4M7xFeaOjeeLdxQMo8P9z7aDBZ6FgAQPw1UTIJmsIfzqFAuUvoJqIBlBZbvDsQ
	eNEUe/KittBLsC3rAwvV2Ld5ViAaiJpnnBxI3DhlLTofFvCYGGI3lkZY3vhIzoEJ5zoUxaKzIe7
	8XUfNEck4PndTJrnYs7X9a83DKxomQ43lkx7r0yJxvzNlyTYHv5QhkVi1XeInOGZJJODWMT00iw
	1rGPe3KLvO3USLP7SLjm/J678QCJjPVgCCWB2VZHg6Sd893M37cql4DiELztfgLz6kYa1aKU03J
	XlTu/xpLZwp3+jM++GsCEyaYYB4O66j5eJpUMIxpwPeR95SQXOJ9oB1JP97PJ0J7JaoSxAjI=
X-Received: by 2002:a05:7301:e103:b0:385:496e:80ac with SMTP id
 5a478bee46e88-3856fe59334mr15100113eec.8.1795478859237; Mon, 23 Nov 2026
 16:07:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Ian Brown <ianbrown3002@gmail.com>
Date: Mon, 23 Nov 2026 19:07:27 -0500
X-Gm-Features: Aa3M54qgJmC0hF1q52QC-aYyx4nHLB2Z1Me263BdD4TgxFqlRi3nUx3bas-VwUM
Message-ID: 
 <CADkawLkUjBXR98rm0bSFa4rZPj-HHsktvYp6J6qduKYfp=W5MQ@mail.gmail.com>
Subject: 
 =?UTF-8?Q?Re=3A_=5BBUG=5D_sof=5Fsdw=3A_MSI_Stealth_16_AI=2B_B3WH_=E2=80=94_missi?=
	=?UTF-8?Q?ng_SDCA_board_match_causes_1amp_topology_selection_and_silen?=
	=?UTF-8?Q?t_internal_speakers?=
To: vishranth.ak@gmail.com
Cc: alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
	broonie@kernel.org, pierre-louis.bossart@linux.dev,
	yung-chuan.liao@linux.intel.com
X-MailFrom: ianbrown3002@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: OPAKO4COHRRIZCXNMBR4HFMNLX333KY2
X-Message-ID-Hash: OPAKO4COHRRIZCXNMBR4HFMNLX333KY2
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:38 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="UTF-8"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OPAKO4COHRRIZCXNMBR4HFMNLX333KY2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGVsbG8sDQoNCkknbSBleHBlcmllbmNpbmcgd2hhdCBhcHBlYXJzIHRvIGJlIHRoZSBzYW1lIFNv
dW5kV2lyZSBpc3N1ZSBvbiBhbm90aGVyIE1TSQ0KU3RlYWx0aCAxNiBBSSsgdmFyaWFudC4NCg0K
SGFyZHdhcmUgYW5kIHNvZnR3YXJlOg0KDQogICAtDQoNCiAgIE1vZGVsOiBNU0kgU3RlYWx0aCAx
NiBBSSsgQjNXRg0KICAgLQ0KDQogICBNb3RoZXJib2FyZDogTVMtMjYzMg0KICAgLQ0KDQogICBP
UzogVWJ1bnR1IDI2LjA0IExUUw0KICAgLQ0KDQogICBLZXJuZWxzIHRlc3RlZDogNy4wLjAtMzAt
Z2VuZXJpYyBhbmQgNy4wLjAtNDQtZ2VuZXJpYw0KICAgLQ0KDQogICBTT0YgZmlybXdhcmU6IDIu
MTQuMS4xDQoNCk15IGtlcm5lbCBsb2dzIGFsc28gc2hvdyB0d28gUlQxMzIwIGFtcGxpZmllcnMg
YW5kIHRoZSBnZW5lcmljIFNvdW5kV2lyZQ0KZmFsbGJhY2sgbG9hZGluZyBzb2Ytc2RjYS0xYW1w
LWlkMi50cGxnLg0KDQpCb3RoIGFtcGxpZmllcnMgYXJlIGRldGVjdGVkLCB0aGVpciBvdXRwdXQg
c3dpdGNoZXMgYXJlIGVuYWJsZWQsIGFuZA0Kc3BlYWtlciB2b2x1bWVzIGFyZSB1bm11dGVkLiBI
b3dldmVyLCB0aGUgaW50ZXJuYWwgc3BlYWtlcnMgcHJvZHVjZSBubw0Kc291bmQuIEJsdWV0b290
aCBhdWRpbyB3b3JrcyBub3JtYWxseS4NCg0KVGhlIGlzc3VlIHBlcnNpc3RzIGFjcm9zcyBib3Ro
IHRlc3RlZCBrZXJuZWxzIGFuZCBhZnRlciByZXNldHRpbmcgdGhlDQpQaXBlV2lyZSBhdWRpbyBw
cm9maWxlLg0KDQpUaGlzIHN1Z2dlc3RzIHRoZSBCM1dGIHZhcmlhbnQgKE1TLTI2MzIpIG1heSBh
bHNvIGJlIGFmZmVjdGVkLg0KDQpPcmlnaW5hbCByZXBvcnQ6DQpodHRwczovL2xvcmUta2VybmVs
LmdudXdlZWIub3JnL2Fsc2EtZGV2ZWwvQ0FMLVVpV2c1PW91UD1HTEdzb1pvdjFXdHVFbVRNaEhO
cGNjVUU5QTJtdT1RTlZ3SkZBQG1haWwuZ21haWwuY29tLw0KDQpJJ20gaGFwcHkgdG8gcHJvdmlk
ZSBhZGRpdGlvbmFsIGRpYWdub3N0aWNzIGlmIHVzZWZ1bC4NCg0KVGhhbmsgeW91Lg0K
