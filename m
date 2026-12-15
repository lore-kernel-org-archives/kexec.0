Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9726C606A321
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 15:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4AWJHjXS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4Vm/aUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=; b=4AWJHjXS72znyoSHrLCD2wpT66
	5ICIBDtNfJna1kj9yTK5GMZ/6s68IxVW9uxBvQAUEVAYjxt4KH4ehLOfwgyk04YbZbV+/NsiV3Us+
	ToH0jTM4x2mDT3bSV0BpP2OkwYiNCB4cv/EdYQD4Aquuuz8FEu+PPBZzpVFGa9KAdr1ZF8ol27U7D
	Pp6j4AwKEkZRSUJq5ropUOxDwA5tKsFnQzviaRHaUaBfPkxVb7bwWYupHkiBLp1K8mi6e84Kf4BHQ
	SgQFq3lrNCB4g2VttVU2t96hkm7k5AC/TBFtkHhyLGY8UrBPPyyZLYPFyfdOCRdS5qgTXQZHWPlso
	ERrxVNFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUBd-0000000Ayau-2ANj;
	Tue, 15 Dec 2026 15:11:29 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUBa-0000000AyaK-2kw9
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 15:11:28 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-680956596cbso653021d50.0
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 07:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347485; cv=none;
        d=google.com; s=arc-20260327;
        b=hfnoYriTeuidLxcl2ZTSeBOlTMGXaS6pYzjxGn5M9st6J4/X7SrcchWImQ0N2KOR8M
         mFLP+dH+NRhPSDsiZT1ZHMgzafsZb0YTHKlfWufH6vpcttojleKPySVDryVgXOqNC8eu
         +BY66mgc+cE+oGsI8git48C79Zl11y4WGCk+i3eyOOo/05Ag93Vyz9AnRQzbzyc10Pjo
         zqEE8kIQzBtD1ljUZOLUy4fI0Sry4pS3cVP+bDJhNUT/Lo4O5oqy0lkiSm3Mj4CLzvrs
         d9oj8OcJy+PyDug3nJ8PMwDlPJph80cG3vyT8zJOZ6/BON4MqZFCzmEaglUC0BkX98yb
         CAFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        fh=tXlpSw+yUk3UpwwMyK3VCYiaOk6tMgwSOWhVVxYh+oQ=;
        b=e3NT9qVgdUfSK5svHBbj4fynN/5glsztq1edMKjKaG/I79uqexzk7xApCfAa2acJVg
         8V68x1UN9OlWdcM3kCRqUXabutVGhvob42CfnAG46B/c5FGT87hedy8pkqXDHAvDcYXU
         xdRqITmbuKPrCUzBf9nWE7ZZ6fBaLTxRt4UwdREru09bsNU04Mjme6N27kYUqYMrsOpF
         fbJepkeLrxBzMsUmwb4yEkXa1n9rgbHd6Wr1XYaGD30P5ziHZX0i+KirOrEtCFkgCTd7
         F2OvjjTceoYyZnDvgLq+FB3lHzW0Lu7I5D097v/hGUVgnUIxjeaE2LC7fgai+iFrIEtK
         t/RA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347485; x=1797952285; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=z4Vm/aUou5/vkV1AE5Pnby6/lIwL5A8dScKudC872dfqfArqQwxumAsxzh/D/NSu9r
         xBXtmRp3jV/Ajdan3nLkn+DE503ENCJ3NipeLdnmUcuyVYBQQ7EBABswMYK+rifgFIxS
         35gyDz0Hur1w1IU13Htch7qWy3RhXhTUxaV36Qmy9ngMlMWYoKEP8GBEsDN6TQWXvyvI
         UrNiqoNGyJxkoQar01bGDNPVJGcKe7N+BHHgX5+PSoUiRJ5pqScOhhYBRzDEVCzZSgtW
         m3l0xzcCIrw1MjB3JbMqQjUdgS4InfHLIQsC0QkrN0k1EQUknl8qe90+Ebwh+AyiW6Yl
         Ax7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347485; x=1797952285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=OGuwZcqV+m4WYTCdf8fsdcN4kNxCnbHRPN98kh/7iwHUA8/IBFd7ZtOpLsFq9RR3ym
         S7Lb3HTcqmkQGUceviDELRfXzW0gqOeFLqdwgjjZ22lEXoseQLh2vZ5TE6wIIIBZFuE9
         LfICgowCLpAGDTAY0CuSa+UXWNB1f5Ahz+e53uuSNYUzrieQ2P4LAI82/E6Rt63pmm7n
         tzscu23R0JBzifNwqL+ICEXWDuiFvb0blMTtXRRnr9vGKSEftxXI1MYRYcMyu1TjbSeO
         tE9j7ZOhAX7wZsC2YdbegHMnzjgiuV6T5CzhmXfauvKebIP5EfQVbAp4PwMewenxs6Gr
         tlIw==
X-Forwarded-Encrypted: i=1; AL+hErE4TPy4l6eUzDMzjOQeAgTGLP6FjBiAXUWKBd3vbtyWcUeOLgldukGOJYev9ElDOSDsT0igew==@lists.infradead.org
X-Gm-Message-State: AB4q+uEZmgrY0HmSO/I3OmHucdkmp+Jm2cCzYDeXYPSbjQ+/kiUazB05
	VwcxknMRvMfISoQseMZDePz8shSLO7eA6V7Pi67qCi1zPtMfbOLPZ9EAPx+nmitqIDvVfNQBz35
	iyzBOXynSUXY1FID3OElX7XF1aI0RtOs=
X-Gm-Gg: AZFdTZcV3qDQFNotdHptKQuo4kYu9ssvoWNbDH5vkKm42guwyi05GU4EqT+qOCLQLMc
	QzFoeAOviUSBqLjblaUXwh1xuBlB+GRRNKVT/Rx7StvhzDPV7ZV5ws0Y81r5OKHqhOzsVwofNs2
	7TkdvQrgDUmGcMb5HdusO+gILFimL3VAlga0ltWrK1IoQ3RcBnXHEBjOCRBQXULffh/5G2HdkDx
	Ymby+Ro/MYltu+s0xAuwSPQJIjnKSjJhOjNskWPwr4AcfQ4uv+xoTTIHB+dKU20m18GLxUm7J7q
	25EKcu32gkNQ55WPsz0oj9kxQt33sdhVGm6c+f8D9kEXzdHNakkOD5aUXi+nbV+baWcHN5OzX1C
	BjqFxhLQQ/PnHHekgL8dsZTsDHleAmux+Pg==
X-Received: by 2002:a05:690e:1202:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-68093de3518mr1316741d50.102.1797347484511; Tue, 15 Dec 2026
 07:11:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 00:11:13 +0900
X-Gm-Features: Aa3M54qldcl-ta08nJnA46qCqWd9fqbAsMl9thY2oKiLtubBjLWN7sXN85PoXo0
Message-ID: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: georgi.djakov@oss.qualcomm.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
	peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
	gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
	ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
	apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
	brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
	pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071126_739121_3786F109 
X-CRM114-Status: UNSURE (   7.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Georgi,

> Figure out if "ceiling" the right exposed semantic, or should it be an
> exact target that fails rather than falls back

I think an exact target would be more appropriate for the
ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
ZONE_NORMAL and the migration succeeds, we incur the cost of copying
the folio within the same zone. With an exact target, if allocation
in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Is there a DAMOS use case where falling back to a zone below
target_zone would be useful?

Thanks,
Jin Jo

