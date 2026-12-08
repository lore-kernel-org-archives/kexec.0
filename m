Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC57606A330
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvhT/zY9;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hl3FM2/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=; b=cvhT/zY9X1hKCoYI0A/l3blHDh
	/p3gqBF7t5miJYgY6gRC1201JnvQhcGj/6gVJRZk5m4HU9uCnBPqVinJBSangXbbJN364+AABUIKj
	TxTeaSAS+s6kCWhLwB19Nu0qdnoUls8cpJRNYtsbRYlWZ5dPmHPiv8fi26vId09iWdxazgo+oBJn5
	6hymxAhGl91EVIaVOd8r7T6TwWFt2p0JFYNo3PPomBq7cNgd5ZOEXxIOadCpxAFDMgNGgU9P7wOdl
	YX1NH9Ku42MNdnk7QOWxeywTOk1AQnAfyq6uz7yPywsk3L4jMZHNJZnoIZdRvuA4vN23XK/BjrsOq
	PwBxQ7wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaobv-00000008H0A-3kmP;
	Tue, 08 Dec 2026 06:23:35 +0000
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaobt-00000008Gz1-1Nm3
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:23:34 +0000
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67db763cec7so3665274d50.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 22:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711011; x=1797315811; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=hl3FM2/AUJZZwhhJqlmgdVa5P8eSRzdpnrEza2Km7ku6Q9GCs3gFYrbrMzjShK2m+L
         SOHSiQHpl6SkyMMt4M0ucQda3hCCk8OdD4Wb5Gj+iXkvOz6xkJdbnN/T3nTn4w+N5zmQ
         XHG4SAHlHUT2raq49b/lZDfKOBPydSTkRv4c8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711011; x=1797315811;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=tENOzArYqWLO1NM84TkTKy+ha+Gpbg0cUvF04KzCwdSE4qeoAc25a9J+thqW9q3/ZH
         UgadKUK54hPHI+SEKQlnftqKFiMw7kWToQvaUcPLFjuQoPgKWR9NpuCK3AVjSNB/pXOg
         i6ILUIS2t16DHqBIyoabwApM85FjShUK21izq/n/7RrZfe5icxrLP7FoqjuRD7wx8Z4m
         TjyMIRjge4Rk5mCkM39rtRY9g3PS4UeSDVZtlDSZgDpreD3K0E7IbxZ/trgdarmhjA43
         n2n87o0Q/0m2ytBckvkMNjfqVVCtpL9J7WkqVFSOwDrSd6szrw1Clut4wjN02pplxT1V
         DztQ==
X-Forwarded-Encrypted: i=1; AL+hErFvevfpNHFinSZ/xI1xr4vXW0AwZNNYp6KhTyOQtNUII+a/UTqt5tGsY3B2J1KIW1/2f68nKw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH8k0aK2s2BSfVCvb65A+DjoixK2nG3BjkVPH6+i5JvjCTqW8ej
	nRoIhnHOBTIJfv94iIuaeCxDMRaGJlIV4idUQnOypDW8PCJwOn86sCCziEmuS6fRtnA=
X-Gm-Gg: AZFdTZfpGyFn3I00+x0BFUVnI0RHpHm+66PAdj4+hx7o1F3R43cvNn0Qu5o6LJdXD95
	urC8AcsAsYJjK7FP58rHTZ8o11mpTkMW9yKA0bBs31CB2rggjiH513f54qztNzlQKOHr1vw/QZj
	IbH5UElGES+5X8mCS2tvET3Zb/frGj/66E+W3l8Hd9/xxuXEaRiE8v5+VLppQRM5iIb/9cbiXmo
	xKJu+0bDvvGb0V8211Ri0eG2x3ufUM+ilnQ5VesEHEPeQYFNaVIgWqZDPBygxokGykluaeNttmo
	mjPQLJ17wTAQeWB9RgBPOR2QUlEumXoR71UFRcqu2Cvr1M5Fal5B+jvlhmVGOEVIyc2aX2LLCBG
	9NoGY4tJ/PTRLT6yoKt7lFtpetJOVKqdCg7WizVNX3E8lAkkt46j69ZPZukClD8Xb27IETSu6av
	cMn2o9/bJVhJPakEHdwkXZppcTYwmqpRh6v/fR+9yTEcuY/dduqfq6IMD4sTrToaoZv/2eBTx+4
	PDrgyPOIdCPFFzFbtdDRCYzixv8Tk6qUM/hdMQAiJGdDS9agPG3pGw5TqjffYk+Xp5ZE+obUjvm
	rpGF9zYQjKaOAjMbkcVXQHpDf49AF7PFvGdjDPY12XaTU0KkBaVHJb54kqKuJfxyRAuhvhXcOQL
	gHlV4oSLwZL6ig4e4m3xl+3oDDbTf78oGK+VNQzHIZ/hah6DMjf1ZtUPh3Y0p5BGwtEWT8lsonQ
	RSkL55R7Arqzb2ZBNx8kkV9GoP4R+K98GD6p62BqcE3rIpFFJKMdAz1yAwpvXkfTXk0GCkR+2zQ
	p5Pa797QD/Y4UCzDvcjHyc=
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id 956f58d0204a3-67f724cb681mr4753405d50.119.1796711011511;
        Mon, 07 Dec 2026 22:23:31 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bbc4sm5789124d50.17.2026.12.07.22.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:30 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:27 -0800
Message-ID: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_222333_384491_ADD7BCFE 
X-CRM114-Status: GOOD (  14.76  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
the argument before they check that the command matches the op in its
table slot. So a command from another driver whose _IOC_NR() happens to
fall inside the table gets EFAULT when its argument is NULL or otherwise
unreadable, but according to liveupdate.h, this should be ENOTTY. For
example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
0x40) on a session fd both fail with EFAULT.

To fix this, let's look up the op and compare its ioctl_num before
calling get_user(), as fwctl_fops_ioctl() already does.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 7 ++++---
 kernel/liveupdate/luo_session.c | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..0dc6c1c81c10 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (err)
 		return err;
 
-	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (ucmd.user_size < op->min_size)
 		return -EINVAL;
 
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..42b70953ff92 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (ret)
 		return ret;
 
-	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (!luo_ioctl_type_valid(session, op))
 		return -EINVAL;
 	if (ucmd.user_size < op->min_size)
-- 
2.56.1


