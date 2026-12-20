Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C26E606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 16:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g5Y5SpkR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=siqkCCl/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=; b=g5Y5SpkR4v4O8hhy+nBStLy4ze
	sybOIGfUi1ylDnRsUf893lnjwaTzdy/7EmaDyCf9+NlvXCjk7987k19a8MIz1SVvTWtRQonZs4Qgt
	3w5fDFEg/DZ+CxCiEgUr+8QmTB4rbMwFTl0G6fKRtprovGyft0pbZ/lzZ/+8TCK6ODG4L6NnldMMC
	q8lEcbpoZ+QGoPiiBvJklgNGUndfPUCJyIm4P2bQPjIrTbwMLoeQV7jurTZlmPy7c0XumXYoLTADv
	IeKGGuR+74b21CkUwijRuV4h7QycjmrQ4mbi96QJzXukezFDqdHHvlNZ96gwmFesuO5H4ALOvOJqU
	7k7IYY4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJyS-00000006ZKn-1ayY;
	Sun, 20 Dec 2026 16:41:28 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJyQ-00000006ZKE-1LDL
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 16:41:27 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so20922315e9.1
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797784884; x=1798389684; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=siqkCCl/+p7jLEuEqiOPosWvNnilIFKydwPAZ1TdsoBFDKHvvXq0tTYYtVD2DDLr30
         JnrRgWRA1SJzL28AVyYLs845W4U89NXXNHx6HAEuRWgwMAU0VyR6u/j2bGnNWZAvh9uM
         uN68OzJdhss5Gi5I3K9a/aS1Zk+ptANPz+rAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784884; x=1798389684;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=ur+M5MLb2PhMeRfAKaplHVXX6dcPktSV8FopVF7iyI3Xkh8q3flw9cxDN3KKJdIPIR
         4V+31MmIaXxsQCT7U2DAhYnOjJkgCLsUzLcgxYmT8pnR4OJ+PEcgIBEyvRQeBFBUDk5U
         3Aq5tex8FKQxF0vBPz0cyOPMo/rd0lO9YFCFIPuq1CvsqVzRzsIltr97jGFnhBjxHRtZ
         KDBzhvecNQ9iDB8Clh5M4M3LWDZAjg0TZG6ascZEPsR5xCnR+7Xu7V0N3Dihkrq0tBEI
         DVqM5inCkeIbWGYshQPKX4YWRWepu/uDb3xX3SmvP4wZrXHw6GfLu6WPPZxv1TGF7uEF
         8Bwg==
X-Forwarded-Encrypted: i=1; AL+hErENZYyuTNvYXFm087+3Nh9aiFX1CV1+zzibvOLSyVrq/120GynRegRqTqMaV//Iyj7A7EDHrw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGn2AhYlp6sQsbUJyXAxHbNpnKDI3qBkGfajftA06zq+opYbxY6
	qpwwk6Y0rOapC/rTAVhtOVOZxCWM0vQCV9lvpokCCc/Yiu0JlmxQrkAss9MRcdE01orWhFeIy3L
	DPEHU+YUMyZIQ2qo=
X-Gm-Gg: AZFdTZd+h7dozcq72qnder5M4rxxjgGxwL0u0FxqWzP5hfElvC98xM779oiMNADTAwX
	Kdwu8txslo1LgktDUtnrSHFNzRwTR+xrOkZHTx+H4F8F1WYIVYCxu1V14xh7dBuiHpAnKjjpcIM
	feaCwLt+Q+UW9Dszydil3Yk0UuXJos9TzxLrKCsCgo+JmBNcLFt+ynFK8PwBYjiAOPE3ijByPhD
	sBB1wgqSI+w5kaDaTrypnSqfegknq3KCMLaYDQygSa4odde083HJvmFsaFGIqvRblyvEsK1Buio
	XUMX/1zu6yBPXlTp++Vh+y118n61UZRkHrRBOErM2nKXplgZaA4V4yVINyzTGpgrquL16heiMQ6
	PIDkA7OLVeqzdPSYz2qnhj7ZtLhct1dD8k5Fvc6xUiqLwNZbbuM/7nau6hCn3efxRRuJyrjy9Jf
	V+KG13q8D0AiGdJeVa7M4CBOLble9/6PZFTAj+3zhokUPpWlrsEb/MNJjzRaOPMp9dZQbkysjxk
	yrhpQtcXjH2XuEfp9CDnpwlA+D8El0Dj1yoTBlj5of+YVSafrHmBc9jqLcHmq62zbJ5N+MGVTXH
	O+KFLPM0m4gxuN+rHxhEPwXlDnndFIvwxdqBOh7X+lgA4sBjPSlpCEXV8u43SBkBVTszNfFBk0y
	5rp1BIoIUlGBWzFLph/uNZMCC6CoosklpBpS7ALVkf6vs1mzuAGiuy23MSxY8BPwB++cD1SlVeT
	8TAi7rEUfyLTHEfl+Koo5w6rHhkjHC64dUJB/A3KXKZh1mxEH+R03hZXOg1K14iEklIurHD6pp+
	gfhJkUyipCjTv0ZxOPm5BjpZ3HFyL1R+OYJkE68WfM=
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr88852605e9.8.1797784884302;
        Sun, 20 Dec 2026 08:41:24 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm116794595e9.3.2026.12.20.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:41:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:41:22 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, liveupdate@lists.linux.dev
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, leotimmins1974@gmail.com,
	David Matlack <dmatlack@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
Subject: [PATCH] liveupdate: Don't leak FLBs whose files are finished before
 retrieval
Message-ID: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_084126_394206_25DC2B8B 
X-CRM114-Status: GOOD (  15.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An incoming FLB's count is loaded from the previous kernel by
luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
reference before it retrieves the FLB. If nothing has called
liveupdate_flb_get_incoming() by the time the first file depending on
the FLB is finished, the refcount can underflow and we never call
->finish().

Nothing in-tree hits this yet but it seems pretty clearly wrong.

Leo found this in March and Pratyush posted a fix which retrieves the
FLB first [0], but it was never applied. Since then the count has become
a refcount_t and the retrieve() status is remembered, so let's do the
same thing on top of that and retrieve the FLB if that hasn't been tried
yet, then drop the reference.

Link: https://lore.kernel.org/r/2vxzmrzlfq4e.fsf@kernel.org [0]
Fixes: cab056f2aae7 ("liveupdate: luo_flb: introduce File-Lifecycle-Bound global state")
Co-developed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
Pratyush, let me know if you'd rather not have C-d-b :-)

 kernel/liveupdate/luo_flb.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..ab2019c7c101 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -214,16 +214,19 @@ void liveupdate_flb_put_incoming(struct liveupdate_flb *flb)
 	struct liveupdate_flb_op_args args = {0};
 
 	scoped_guard(mutex, &private->incoming.lock) {
-		if (!refcount_dec_and_test(&private->incoming.count))
-			return;
-
-		if (private->incoming.retrieve_status <= 0) {
+		if (!private->incoming.retrieve_status) {
 			int err = luo_flb_retrieve_one(flb);
 
 			if (WARN_ON(err))
 				return;
 		}
 
+		if (!refcount_dec_and_test(&private->incoming.count))
+			return;
+
+		if (WARN_ON(private->incoming.retrieve_status < 0))
+			return;
+
 		args.flb = flb;
 		args.obj = private->incoming.obj;
 		flb->ops->finish(&args);

base-commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
-- 
2.56.1


