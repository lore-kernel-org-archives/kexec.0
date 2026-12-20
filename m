Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F6A606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 17:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PcXUnXBI;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZRpW/mHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=; b=PcXUnXBIUWpLVzO/cVbPqw/lGT
	35eBvnRvVkTz2kQiw76cB4eCRZlcl81PbbYkd+B4oL/XoRHKjOhCwx+7NwPbgzKRG8vY9xLIETS5w
	6jqNfY+N4yxtcPbSLD35xt0k6u4ECV6fmN0ieUrgFafwC0LvTUQkTJDL1n6VCLCI/dLIzAmYQdu4J
	46bEXHOfcgLOcghhOtjcgcPwbuqvnxwwsefFhUdb+mx7rkOpzc+OyC44a/uUIcbMjZMyz15PRiWto
	geWiugF6H6hbZaSy4OvB4IqVjzCBeHEeQGABVa29d0/aB9DmGw2Jv32/p0+HjH1+PgWCZNPZ3r5yF
	SowtH00Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKcU-00000006atz-2UnW;
	Sun, 20 Dec 2026 17:22:50 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKcR-00000006atZ-3E3r
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 17:22:48 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd84544573so25856725e9.0
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 09:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787366; x=1798392166; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=;
        b=ZRpW/mHw+PytyyPIpRed3jMEQ/GUHnAeQvk1bAwVRp6TawgGVCG3KB970TrIfn8VsT
         HPxwhEclfGNVkjK13Q+ER8a3442geDkUbnDdmnZMmNJmgIpPGgyWdVjMkJ/Pv7v+3jAB
         ai8eeVpAsuVOj8G8RHYGVFpXrMeXjAZJ7uUUc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787366; x=1798392166;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=;
        b=h3JZkh1jQUIWCYIwDk0UsecsmcOmcEdMeDeSWytal0LFY6oBmfx5WN1dkn6Eb+pXna
         +p/73yk/XterKJyUgsztiXRMJ0bL0Z6BHfpka5xXd2ohEffSbQpBL6xFng6kSCQ2VDYn
         YLEOZm9g7RWqq51hZa7tYA8rywcqUoJqPHvKD3hCgUsI3CU1tn/C+X8Jjxa2frinfua0
         daKaMaySl51hos+b8pBOHhf62p+4ZZt+sWdtKlBS3n1W+yGQ0bnsNTbnw4S4v9cdMEuB
         fQ8D03LsT3BPOHLJJIDYdWhjY6ac+o93+xdw1c4t7OcHjQe+hmgUb8pHAK6jcKxN1lZh
         fJRg==
X-Forwarded-Encrypted: i=1; AL+hErHjMEsPQK6Kvwh7xK8mExZqWoqk5xWHssdZx2IxKTH4pD9CWGn2RpMFCX2Ubmx7BJ7Y1o3bHQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGv+TqjOJSgWZS1AKbONlEQlq5Q9m4bk7VCCqLQ7GH9UcHAuHJ/
	VPd3WVOH7qpmIEMKWItYLWA4kCmNheoX8AkF8LeLBS6p+zyvtEAiFzq8akJK09dUaxE=
X-Gm-Gg: AZFdTZd8KmMxihD0IFGXNdw+VQ+3CB3P30qV8mWWmpeTz/AYxytbKVqC/cKAaIiZHMx
	VUg+Z5iQav6cn4GGuN9vBRf+c/sTyq6JpGiaUtW9AsLBNS8CmBuTmVF4T1KkEJ6RKgQ1CQLUPQD
	MXzt3iSL5Tg+kAOehhBUpcE9EmPsFXUy4AC4L085fOZKs9fAEjr5ZOvy5Y+3AyjCGk9a8whQqrK
	ZfaC13AZ6oYMuTZ2veqFUbLJTxxQ2Nxy7Pzt65QFhzkQOEpFr5HYLg4kNXmfAV8cIOumPsrvzhy
	Hei9UBOVtY8v1LSj5goxsy/Th1J/gaZQjFssym8NnTXQgasKjt/qFpBnaFXc82/NJLrmkoQwsNO
	qz7Oifkmc7ohqVnM5zTVYRwk+Zy9832a9S2hFgaUJCqc+rLjtBLmWSN1ch0CPKYVAJChJCL/7M7
	dWtfbiNDknjnCW2ignxxnDlNWBGCY0PtUkzgJX07BhPdnJHMm+T/qcShXVsueSSw81r9MckSn3d
	nsfELYiPxhSxk+wiuUpoZ4K737rHgfLwTxd+Yb4tYdjSZl8augvAsxyjgOf0XY86mr3CVVgiHLG
	fx0sj+JcsEf144UHrCTTVZWN4DeynCZo+DlTS4UUBaVQbGhOuUUJ/erT8NG4y1u8xjBNpJ9C/VW
	3mBVlwQLro232FvOk0U27bT7plJN/MQ5URixqbePAGecWirUCxG6Mu1W0GtUNBgGMTjkruBMqy1
	MWxiLi48QIKVuUvd0OKdvoDsi9MVlJwBXy+QACmQTmZ39QMMuvXCIPeeVxgC+uTLdhIRVQbtu2r
	EpB8G8dDXD6S+WXtp5WhFJUTOhkQ27CNLOUCsrB6NI=
X-Received: by 2002:a05:600c:554e:b0:4bd:c227:de7b with SMTP id 5b1f17b1804b1-4bdc227df82mr9929825e9.12.1797787365813;
        Sun, 20 Dec 2026 09:22:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm125579695e9.14.2026.12.20.09.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:22:45 -0800 (PST)
Date: Sun, 20 Dec 2026 09:22:43 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	leotimmins1974@gmail.com, David Matlack <dmatlack@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] liveupdate: Don't leak FLBs whose files are finished
 before retrieval
Message-ID: <aygO46aH8eN0ROld@chrisdown.name>
References: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
 <sashiko-outbox-280522@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-280522@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_092247_823055_B62D33F0 
X-CRM114-Status: UNSURE (   4.39  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Co-developed-by: Pratyush Yadav <pratyush@kernel.org> is missing an
>immediately following Signed-off-by: from Pratyush Yadav.

The tag is really Maybe-co-developed-by-if-Pratyush-wants-that: ;-)

Pratyush, if you're happy to have it could you reply with your S-o-b?
Otherwise I'll just credit your earlier fix in the message.

