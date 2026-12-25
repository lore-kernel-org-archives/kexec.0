Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B69606A320
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 19:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKo6j/h9;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PZkWvyO6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=; b=EKo6j/h9UkC+se7/utz6sRWmTH
	bJ6u2ghdPc909L1xjNdjia0pTXDfh/Oe63OYBIkumiUZcH8SQeB85QuvRXsxxGnjE9cfRMskx3v70
	sIuz6omhlskBrUxuUnwTwm3nykKS/6GSdyVhjKJ3v/XuitSdJ4PU5q2monNSSxx5yYtECDTlTy1oN
	1NX4J8BevNtMzG5vODkqAe249CwrrH7xGuUSWNLRu/7QMj7FZ1Q5pYb2Vw/T4G783hjccnpbKkHeN
	+dE1LPGAILf9so5/KmTy/LCbe9LQ78+gNl0+qUcY0xs3PPqFDbOXODplahjGz7He5A836ZE7e/nkZ
	USB/TF2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAZc-0000000GhHQ-0R6s;
	Fri, 25 Dec 2026 19:03:28 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAZZ-0000000GhH6-2N8F
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 19:03:27 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so29823825e9.2
        for <kexec@lists.infradead.org>; Fri, 25 Dec 2026 11:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225403; x=1798830203; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=PZkWvyO64kyx21BPeKNyel5qeXcDz779u/Lyrh6c5lP2fIn1uPAc1x1y/gDlPX+JFp
         QzR7XXriPk9OzZJGGwbXRwLSl3py3IYt6PmZXt3ZIqtCOKpIjPBrDQBLyiK+eRJWaRl/
         AxDpP23TVcEREM4vOb9zEorpCXUyNGaRP6WXI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225403; x=1798830203;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=r32qGbgZUoDSZZ9dUOYsEs1bPpdVjs5KwZwa2SwxavaV7XcxbwAwctXEs5F2PB2B5X
         GJhvEqJnBB03vW8AcDzPtU2YGtN6XM0fMIRERW7NDz1H/Y3mJPX37cRrwMtQczdZd1rB
         yC50MpV83GVYsBn8uo1ug0fmkdDRRSxuQynShSjY7nmlvZOUqhVOLcOrWCDwGVxMMHf9
         XM/VNwL93yqDzt15wyAD/k6yIEZCTvIRUd4hGhgGBpx4VdZegJp4j05VvdZZUUu7JtZL
         TI5eBs3wLS6jpZuC2sOq8i7jXRo01+VIPcsulE6nK/0ObjVKu4WPrXrr//K4toRLjzRL
         7qIw==
X-Forwarded-Encrypted: i=1; AL+hErHV7oo4g25CM8TIRLhbC/0l/aeCHsWuGJgaWzGt0ZkvnVYFeAAp+hFZJvidnNeElD+snkwISQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGYngRZrpB03H6tMhXppYxGBTWvQZvFey7/TQzXWUSboCB/JT6K
	a+UGNpyYoAA/vYMAFkBorthoge77O53OWdpwszUjAoMiXSpnQNCprHQPxfZbwA3Z9nY=
X-Gm-Gg: AZFdTZdALydMORtXTZ+MsYPJ0pvrKPKr+Zhg8rBQ3cOGEKZrwgY96A/hsNO5caTpOWx
	pMrnjXKrsIV9Ha5nj3JVfmMrRIobqAB02mpj454jbJp65M6r8pcPZ+hLbH+1tHk7H7VmRdIcMKd
	Q9YhX1YvvmqLFvNpccV2opcLZ2BIyy+oqRfIb6AN+2Q1aS1XnjkWCgFaRj889n/ADebyKVsze3P
	PUgr0Z/VA7RC8d2Yczr20xLsJgrykXws/b297zEg6B8ASAJrhGEatU3HPzGBhJX5JCHlenMgsTg
	X9ceRUOehK10Y6QFPcs1+CTYJE/tHrdi8PZnrVPKLyhbToHxHN6/+j93WuuCfhP8e12zJHqU+Ii
	IgVUY8mDQBwAvDEnmKatQK6Hdlbt8Nhhn7uyKB4DIiC/iEJ4l9awSZSajuUwSaxpWqf7T0ug5tz
	7vOclHgtbnMhl9Q1SCMiuyBDGGIg06VcWZ8mRXOLQzIPoEauDJrJl6YCILCB9o2CbR/dbLnM3mc
	5z3GEN1m6dtwxagdwo+ByShzhMUOV9gXEaDD1A/RlO+o6WETgFJZKuuqw/hqcQwnU9hYwj9b8dy
	cbqpS9/2BSZFu+FNEvlzCEyMK1LH7r6L6yPUGAYmXn/moqHH0EjXX1MWWN7ryvmOrKK9O6x309s
	2pWgtMQDh1GBCwY795hMMkEOnbvW08EqQWxHpLOVVtOhdcgIAXtQms16TmT2xzFQNsHrfBJ6mg2
	E6a2LI+5UbzAiIpCZlAB4iadNDogz6FbOQds9PJ9qMR27CDUW7KRbsPIenUAFhE9NzOLPomu1el
	+0yU3oemsYfdLZCN1b81g9V9QmetQ==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr210514515e9.18.1798225403105;
        Fri, 25 Dec 2026 11:03:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40610549f8f.58.2026.12.25.11.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:03:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:03:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
	devicetree@vger.kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_110325_637405_547C145B 
X-CRM114-Status: UNSURE (   7.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks, these look good. I reproduced each of these and have verified that
this series fixes them.

As an aside, this isn't necessarily something for this series to fix, but
stale properties can also get in through kexec_load() as far as I can tell
since userspace supplies the device tree there.

On arm after kexec -s in my tests doing kexec -c from the second kernel
ends up passing both properties on, and the third kernel then oopses in
__kho_radix_walk_tree() during early boot.

By comparison it booted fine when I removed the two properties from the DTB
first, so maybe that's something to think about as a followup.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

