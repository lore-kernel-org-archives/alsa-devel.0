Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3771606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=h9CBYd74;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1Hlpzv4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D3CFE60195;
	Wed, 30 Dec 2026 17:32:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D3CFE60195
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648354;
	bh=IIDCvNZ/Cf5EhsZDhP8Hfxnsz4t7jhrnIHJA16t9Ujc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=h9CBYd74E8Dk33ZA/wNWsNpCn3ZuYE+kVxxeTDvuDyt8hsJ3bOK2GRYL9PgtiyuqE
	 qk+5kSYvjouuqJyQdc70L7u9CthxyTpThM1ggoB3EEvGWmtkT2n2YdG+FF7iCWyny+
	 NySEHl/tRpfyg3B/erY3TSOQ6XA8oOG5Z+jHBL3c=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 058D6F805EE; Wed, 30 Dec 2026 17:31:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 0F1E8F80652;
	Wed, 30 Dec 2026 17:31:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 48312F802DB; Sun, 27 Dec 2026 12:04:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798369449;
	b=kH7DMkLXb271UPE9jKV/ayh+pOmLV/uS+8kv4Uw4Yn3r5RnpX7snFUMiyXfky0pk57Y4
	 1Gq72aI3t6m7IK1TS7DvcBWxyvcKafAy+k/eKVOUr4WeqvgSh23GqDDbcczYRvcg3cIMh
	 TEdM0ShtvsPtTe17HSCKFadV2pazQxa4ir34lbhS0myQpW4iM5ifo+O0fkqwnIfONXTmy
	 4YVK6gqb/H3P0xA1wqPnoUEbX92qZxaktE5HDRFa2u8rj0HCaybafLWpvFE/9xmrKNz41
	 Iuu9am4ZdN1KY9VWTr18soSm3BMqCBFHiQPGNcb7NI+pvj7i5pblZokJV0+HqhV0rtQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798369449;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=IIDCvNZ/Cf5EhsZDhP8Hfxnsz4t7jhrnIHJA16t9Ujc=;
	b=hPEMDYGamUzou8aysU+yE4aHoYmRdIg/b//UL26q87CUacUtaxqNkpKMoS+w7f0KKUHu
	 L41qJ2DhqU8wY7UxKsvft2nHi0XtRJqoHsaWXmXPZXOhXbWGW7zWjJ8RlVqe/P173IoEI
	 MskvVQOW4/8RZT4tVAjRjwErkl3tUu1GgUI/fXCkclnSCAJaJdzcHKypneyMYcXfngNfD
	 WkIJqofMKqFVXiSM5malPvQdzi0K9mIJwNLcmr9Q4zvPoUt/PJs3Kdd1xev6XskLGzrdl
	 C7NORTWsPbBXNT4uGE/nyMvvq2R/GGsz5k7keJoHxBD8QXH5ZTGooiu0YKungshTagg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=B1Hlpzv4;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id AB498F80020
	for <alsa-devel@alsa-project.org>; Sun, 27 Dec 2026 12:04:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AB498F80020
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=B1Hlpzv4
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3c29fe665d0so2959441fa.3
        for <alsa-devel@alsa-project.org>;
 Sun, 27 Dec 2026 03:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369447; x=1798974247;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mE83PG4DLaNBTZL1INqTIdkgVmjFM/MBX0TVMIa5KjY=;
        b=B1Hlpzv4prUtMBNHFlS8P2cijzZNReXse8xodOf/oPoJzG429I4pYRntQhHQTsczDl
         amcqJtsMZuQAZmDCtshKQgSatZTmpP7BTBVqAr7ysUtf6kL9JRki+mENWVwYqlg8pF9i
         0rn7AJ/mRtd1o+QlfqMOe5XTm8rBmkoXOe934Aa3LeWhQMuVhdJ77DpDUtQf8sPBi+oT
         /c+5HmJ0Cvp01U6woEolCvvT+f28Wc+KWjXAAINbJFXEvswdnqRA+l3qOe1QMIVq5z6O
         oWyuV5D1yxS/gc/Q9qu9BVOjnrAjYtMPNn5wNnO2CJ4CGtNx+boJgclb/lNqijw0wORL
         H5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369447; x=1798974247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE83PG4DLaNBTZL1INqTIdkgVmjFM/MBX0TVMIa5KjY=;
        b=p+sl4zmErg3OvEMzb0xEI+UGOQct82vR+QMD8gSnWeD3903yJjl3hY11vxK/iaoG5S
         864L9mlYq7nMWPNPJ1WRNyR45uO3sCV+uzq9y0mO9e0JtIKmReapUaW4Jh7Ybp0y6zIe
         XOFuHcnuTwF17H6iJQAtviEzivXLHneSgpiz08yislak0IL4S1cT+9KhaOFF+KWwqK+D
         UGxT/6YJ3GsipGHgp87CPvcHvhB0xv/pS5kyNVZAo2UbxW/lstUiaFIZQFaLxVs3OAYw
         mBw0j1j2FW7qn7sQSB9FyNy3NsPMo7dKZ9xe2qg/OV0/cTBPVNDIkkrjLIvAT6tBVxyw
         24UQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMpaY+NFhQ8w56+uDGMpB0ddSKZoo4+kgIEVAX0lT1AxybSHhrD7sMhHOJcO3WJDvVe7WSou+LZSS8@alsa-project.org
X-Gm-Message-State: AB4q+uEZxNURew4y3fOGdLfT05+mzud15dOu4D0v9Rb/Bn+dDbevZDP+
	qSBSxxP6CYFA2vljbWDwBkbD93nDgUI7tP9XOI/0IgMvdOBFOVIJh2X5
X-Gm-Gg: AZFdTZdMrGfUH9vor5F2IV7mbQj1JRYEq1BDyL9A3CDhwdGph3v+cHHeBCQbCD1IrFF
	u3cmfaK7zMG4lTVF4AaSDGZ+rvlTkKpfSIRlx1ixddkWGCRd0uuBpcsPVuoEsw5fLnut1yxDUFg
	umBlUUoZsFe7dvEtedyWHlHBnfdMCyts9y7budy8Ctso/JlroCYL3fmsSgjSt1ZoslG5Yk7bbyh
	hqrxR75R910vbBKuqYAfnPh1MFy0vLBd0ZIO4s54ykAub+CXbHQLpSac68Ge4Gud6xXlH43v5U/
	NCxcW7v+uulsQLCj35yIySrKvszM3WXSmxwQKJQASDPFjl1uw+4J5/xX6laoKtiUNli/PdMtsOF
	PIXWqXLTABcHu7pyebIw5oxHzdUBec1TF1tfd78Nx8e724OHYS2hIQ7Coy4NM6hsBB2dOWaO1dP
	4TlrH8hY+yHsqyaFDK7Q8Nrz38AJp84XpfSCy8SWTGQTgmhmXptU2iqZXyr9bqZtrQwAF8jE2Fg
	Rk3nb8+AE/bnDz0X9rncL07O7mzGr3QIkcgFrBT2Y8CpPmWzgN2wMq2vRLljvpmoVTiU+mktLnz
	BKKIuOsBpo1VkFS8ukPqL2q1soSPHNDQM4amlRGpnqHFMiV9WuYOvBrau8VgguACCQ/ihqfQ+fR
	r82k8oojGE/vOii0=
X-Received: by 2002:a05:6512:12cb:b0:5c5:ca56:79f5 with SMTP id
 2adb3069b0e04-5c5ca567a6fmr3569661e87.3.1798369447253;
        Sun, 27 Dec 2026 03:04:07 -0800 (PST)
Received: from arch-huawei (95-27-121-144.broadband.corbina.ru.
 [95.27.121.144])
        by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5dc11eb4csm1459813e87.58.2026.12.27.03.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:04:06 -0800 (PST)
From: Yaroslav Bychkov <by3kov8roslav@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	alsa-devel@alsa-project.org
Cc: Yaroslav Bychkov <by3kov8roslav@gmail.com>
Subject: [PATCH] AMD/acp3x-es83xx: fix headset microphone route and disable
 switch
Date: Sun, 27 Dec 2026 15:03:53 +0400
Message-ID: <20261227110353.79642-1-by3kov8roslav@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: by3kov8roslav@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7BJNTB64FMLASADURRJHL7LFQH6EUWDJ
X-Message-ID-Hash: 7BJNTB64FMLASADURRJHL7LFQH6EUWDJ
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7BJNTB64FMLASADURRJHL7LFQH6EUWDJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The acp3x-es83xx machine driver maps the "Headset Mic" pin to codec input
MIC2 (acp3x_es83xx_configure_mics()), but UCM set Differential Mux to
"lin1-rin1" on Headset enable. That routes MIC1 into the ADC and leaves
the headset microphone silent.

Change Differential Mux to "lin2-rin2" to match MIC2. Also fix a typo in
Headset DisableSequence which set "Headset Mic Switch" to on instead of
off when switching away from the headset input.

Prepared with AI assistance (Kimi Code); configuration parse and the
Headset enable/disable mixer commands were verified with alsaucm.

Signed-off-by: Yaroslav Bychkov <by3kov8roslav@gmail.com>
---
 ucm2/AMD/acp3x-es83xx/HiFi.conf | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ucm2/AMD/acp3x-es83xx/HiFi.conf b/ucm2/AMD/acp3x-es83xx/HiFi.conf
index 7917964..e936d48 100644
--- a/ucm2/AMD/acp3x-es83xx/HiFi.conf
+++ b/ucm2/AMD/acp3x-es83xx/HiFi.conf
@@ -66,14 +66,14 @@ SectionDevice."Headset" {
 	Comment "Headset Microphone"
 
 	EnableSequence [
-		cset "name='Differential Mux' lin1-rin1"
+		cset "name='Differential Mux' lin2-rin2"
 		cset "name='Headset Mic Switch' on"
 		cset "name='Digital Mic Mux' 'dmic disable'"
 		cset "name='Internal Mic Switch' on"
 	]
 
 	DisableSequence [
-		cset "name='Headset Mic Switch' on"
+		cset "name='Headset Mic Switch' off"
 		cset "name='Internal Mic Switch' off"
 	]
 
-- 
2.56.1

